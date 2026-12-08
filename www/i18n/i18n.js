
/* ==========================================================================
   RAÍZES AZUIS — OCEAN GUARD 2026
   SISTEMA DE TRADUÇÃO TRILINGUE
   Português | English | Français
   --------------------------------------------------------------------------
   - Selector único integrado no Shiny: idioma_app
   - Guarda o idioma no navegador
   - Dicionário externo: traducoes.json
   - Compatível com conteúdos dinâmicos do Shiny
   - Compatível com elementos HTML de Plotly e DataTables
   - Não altera dados, cálculos ou valores dos gráficos
   ========================================================================== */

(function () {

  'use strict';

  // ==========================================================
  // 1. CONFIGURAÇÕES
  // ==========================================================

  var LS_KEY = 'raizes_azuis_idioma';
  var DICT_URL = 'i18n/traducoes.json';
  var SHINY_INPUT = 'idioma_app';

  var LANGS = ['pt', 'en', 'fr'];

  var LANG_INDEX = {
    pt: 0,
    en: 1,
    fr: 2
  };

  var SKIP_SELECTOR =
    'blockquote, .i18n-skip, script, style, noscript, textarea, input';

  var EXACT_ONLY_SELECTOR = 'td';

  var ATTRS = [
    'title',
    'placeholder',
    'aria-label'
  ];

  var HAS_LETTER = /[A-Za-zÀ-ɏ]/;

  var state = {
    lang: 'pt',
    loaded: false,
    data: null,
    exact: new Map(),
    fragRe: null,
    nodeRules: [],
    preRules: [],
    fragRules: []
  };

  var textStore = new WeakMap();
  var attrStore = new WeakMap();

  var observer = null;
  var observerStarted = false;

  // ==========================================================
  // 2. FUNÇÕES AUXILIARES
  // ==========================================================

  function norm(s) {

    return String(s)
      .replace(/\s+/g, ' ')
      .trim();

  }

  function escRe(s) {

    return s.replace(/[.*+?^${}()|[\]\\]/g, '\\$&');

  }

  function splitSegments(s) {

    return String(s).split(/<[^>]+>|%\{[^}]*\}|\n/);

  }

  function validLang(lang) {

    return LANGS.indexOf(lang) !== -1;

  }

  // ==========================================================
  // 3. TRADUÇÕES
  // ==========================================================

  function getTranslation(entry) {

    if (entry === undefined || entry === null) {
      return undefined;
    }

    if (
      typeof entry === 'object' &&
      !Array.isArray(entry)
    ) {

      return entry[state.lang];

    }

    if (
      state.lang === 'en' &&
      typeof entry === 'string'
    ) {

      return entry;

    }

    return undefined;

  }

  function build(data) {

    state.data = data;

    buildLanguage();

    state.loaded = true;

  }

  function buildLanguage() {

    var data = state.data;

    if (!data) return;

    state.exact.clear();

    var idx = LANG_INDEX[state.lang];

    // --------------------------------------------------------
    // DICIONÁRIO PRINCIPAL
    // --------------------------------------------------------

    (data.entradas || []).forEach(function (entry) {

      if (
        !Array.isArray(entry) ||
        entry.length < 3
      ) return;

      var original = entry[0];
      var target = entry[idx];

      if (
        target === undefined ||
        target === null ||
        target === ''
      ) return;

      var a = splitSegments(original);
      var b = splitSegments(target);

      if (a.length !== b.length) {

        a = [
          String(original).replace(/<[^>]+>/g, ' ')
        ];

        b = [
          String(target).replace(/<[^>]+>/g, ' ')
        ];

      }

      for (var i = 0; i < a.length; i++) {

        var k = norm(a[i]);
        var v = norm(b[i]);

        if (!k || !HAS_LETTER.test(k)) continue;

        if (!state.exact.has(k)) {

          state.exact.set(k, v);

        }

      }

    });

    // --------------------------------------------------------
    // CONSTRUIR EXPRESSÕES DE TRADUÇÃO PARCIAL
    // --------------------------------------------------------

    var soltas = new Set(
      data.palavras_em_frases || []
    );

    var keys = [];

    state.exact.forEach(function (v, k) {

      if (k === v) return;

      var letters = (
        k.match(/\p{L}/gu) || []
      ).length;

      if (letters < 2) return;

      var isPhrase =
        /\s/.test(k) ||
        /[^\p{L}]/u.test(k);

      if (isPhrase || soltas.has(k)) {

        keys.push(k);

      }

    });

    keys.sort(function (x, y) {

      return y.length - x.length;

    });

    state.fragRe = null;

    if (keys.length) {

      var parts = keys.map(function (k) {

        var e = escRe(k).replace(/ /g, '\\s+');

        if (/^[\p{L}\p{N}]/u.test(k)) {

          e = '(?<![\\p{L}\\p{N}])' + e;

        }

        if (/[\p{L}\p{N}]$/u.test(k)) {

          e += '(?![\\p{L}\\p{N}])';

        }

        return e;

      });

      state.fragRe = new RegExp(
        parts.join('|'),
        'gu'
      );

    }

    // --------------------------------------------------------
    // REGRAS DE TEXTO COMPLETO
    // --------------------------------------------------------

    state.nodeRules = [];

    (data.regras_texto_completo || []).forEach(function (r) {

      var target = getTranslation(r.para);

      if (
        target === undefined &&
        state.lang === 'fr'
      ) {

        target = r.fr;

      }

      if (!target || !r.de) return;

      state.nodeRules.push([

        new RegExp(r.de, 'u'),

        target

      ]);

    });

    // --------------------------------------------------------
    // REGRAS DE TRADUÇÃO PARCIAL
    // --------------------------------------------------------

    state.preRules = [];
    state.fragRules = [];

    (data.regras_parciais || []).forEach(function (r) {

      var target = getTranslation(r.para);

      if (
        target === undefined &&
        state.lang === 'fr'
      ) {

        target = r.fr;

      }

      if (!target || !r.de) return;

      var rule = [

        new RegExp(r.de, 'gu'),

        target

      ];

      if (r.fase === 'antes') {

        state.preRules.push(rule);

      } else {

        state.fragRules.push(rule);

      }

    });

  }

  // ==========================================================
  // 4. TRADUZIR TEXTO
  // ==========================================================

  function translateString(raw, exactOnly) {

    var n = norm(raw);

    if (!n || !HAS_LETTER.test(n)) {
      return null;
    }

    var lead = raw.match(/^\s*/)[0];
    var trail = raw.match(/\s*$/)[0];

    // Tradução exacta

    var exact = state.exact.get(n);

    if (exact !== undefined) {

      return exact === n
        ? null
        : lead + exact + trail;

    }

    // Regras de texto completo

    for (var i = 0; i < state.nodeRules.length; i++) {

      var r = state.nodeRules[i];

      if (r[0].test(n)) {

        return lead + n.replace(r[0], r[1]) + trail;

      }

    }

    if (exactOnly) return null;

    var out = raw;

    // Regras anteriores

    for (var j = 0; j < state.preRules.length; j++) {

      out = out.replace(
        state.preRules[j][0],
        state.preRules[j][1]
      );

    }

    // Tradução por expressões

    if (state.fragRe) {

      out = out.replace(
        state.fragRe,
        function (m) {

          var t = state.exact.get(norm(m));

          return t === undefined ? m : t;

        }
      );

    }

    // Regras posteriores

    for (var k = 0; k < state.fragRules.length; k++) {

      out = out.replace(
        state.fragRules[k][0],
        state.fragRules[k][1]
      );

    }

    return out !== raw ? out : null;

  }

  // ==========================================================
  // 5. VERIFICAÇÃO DOS ELEMENTOS
  // ==========================================================

  function isSkipped(el) {

    return !el || (

      el.closest &&
      el.closest(SKIP_SELECTOR) !== null

    );

  }

  function isExactOnly(el) {

    return !!(

      el &&
      el.closest &&
      el.closest(EXACT_ONLY_SELECTOR)

    );

  }

  // ==========================================================
  // 6. NÓS DE TEXTO
  // ==========================================================

  function translateTextNode(node) {

    var el = node.parentElement;

    if (isSkipped(el)) return;

    var cur = node.nodeValue;

    var rec = textStore.get(node);

    if (rec && cur === rec.t) return;

    var t = translateString(
      cur,
      isExactOnly(el)
    );

    if (
      t !== null &&
      t !== cur
    ) {

      textStore.set(node, {

        o: cur,
        t: t

      });

      node.nodeValue = t;

    } else if (rec) {

      textStore.delete(node);

    }

  }

  function restoreTextNode(node) {

    var rec = textStore.get(node);

    if (!rec) return;

    if (node.nodeValue === rec.t) {

      node.nodeValue = rec.o;

    }

    textStore.delete(node);

  }

  // ==========================================================
  // 7. ATRIBUTOS HTML
  // ==========================================================

  function translateAttrs(el) {

    if (isSkipped(el)) return;

    ATTRS.forEach(function (a) {

      if (
        !el.hasAttribute ||
        !el.hasAttribute(a)
      ) return;

      var cur = el.getAttribute(a);

      var recs = attrStore.get(el) || {};

      if (
        recs[a] &&
        recs[a].t === cur
      ) return;

      var t = translateString(cur, false);

      if (
        t !== null &&
        t !== cur
      ) {

        recs[a] = {

          o: cur,
          t: t

        };

        attrStore.set(el, recs);

        el.setAttribute(a, t);

      }

    });

  }

  function restoreAttrs(el) {

    var recs = attrStore.get(el);

    if (!recs) return;

    Object.keys(recs).forEach(function (a) {

      if (
        el.getAttribute(a) === recs[a].t
      ) {

        el.setAttribute(a, recs[a].o);

      }

    });

    attrStore.delete(el);

  }

  // ==========================================================
  // 8. PERCORRER A PÁGINA
  // ==========================================================

  function walk(root, onText, onEl) {

    if (!root) return;

    if (root.nodeType === 3) {

      onText(root);

      return;

    }

    if (
      root.nodeType !== 1 &&
      root.nodeType !== 9 &&
      root.nodeType !== 11
    ) return;

    if (root.nodeType === 1) {

      if (isSkipped(root)) return;

      onEl(root);

    }

    var tw = document.createTreeWalker(

      root,

      NodeFilter.SHOW_TEXT |
      NodeFilter.SHOW_ELEMENT,

      null

    );

    var n;

    while ((n = tw.nextNode())) {

      if (n.nodeType === 3) {

        onText(n);

      } else {

        onEl(n);

      }

    }

  }

  function translateTree(root) {

    walk(
      root,
      translateTextNode,
      translateAttrs
    );

  }

  function restoreTree(root) {

    walk(
      root,
      restoreTextNode,
      restoreAttrs
    );

  }

  // ==========================================================
  // 9. OBSERVAR CONTEÚDOS DINÂMICOS DO SHINY
  // ==========================================================

  function startObserver() {

    if (
      observerStarted ||
      !document.body
    ) return;

    observer = new MutationObserver(function (muts) {

      if (
        state.lang === 'pt' ||
        !state.loaded
      ) return;

      muts.forEach(function (m) {

        if (m.type === 'childList') {

          m.addedNodes.forEach(function (node) {

            translateTree(node);

          });

        } else if (m.type === 'characterData') {

          translateTextNode(m.target);

        } else if (m.type === 'attributes') {

          translateAttrs(m.target);

        }

      });

    });

    observer.observe(document.body, {

      childList: true,
      subtree: true,
      characterData: true,
      attributes: true,
      attributeFilter: ATTRS

    });

    observerStarted = true;

  }

  // ==========================================================
  // 10. SELECTOR DE IDIOMAS — SHINY
  // ==========================================================

  function getSelector() {

    return document.getElementById(SHINY_INPUT);

  }

  function updateSelector() {

    var selector = getSelector();

    if (!selector) return;

    if (selector.value !== state.lang) {

      selector.value = state.lang;

      if (window.jQuery) {

        window.jQuery(selector).trigger('change');

      } else {

        selector.dispatchEvent(
          new Event('change', {
            bubbles: true
          })
        );

      }

    }

  }

  // ==========================================================
  // 11. COMUNICAÇÃO COM SHINY
  // ==========================================================

  function notifyShiny() {

    if (
      window.Shiny &&
      typeof window.Shiny.setInputValue === 'function'
    ) {

      window.Shiny.setInputValue(

        SHINY_INPUT,

        state.lang,

        {
          priority: 'event'
        }

      );

    }

  }

  // ==========================================================
  // 12. ALTERAR IDIOMA
  // ==========================================================

  function setLang(lang) {

    lang = validLang(lang) ? lang : 'pt';

    var changed = lang !== state.lang;

    if (!changed && state.loaded) {

      updateSelector();

      return;

    }

    // Restaurar textos originais antes de reconstruir
    // o dicionário de outro idioma

    if (
      state.loaded &&
      state.lang !== 'pt'
    ) {

      restoreTree(document.body);

    }

    state.lang = lang;

    // Guardar idioma no navegador

    try {

      window.localStorage.setItem(
        LS_KEY,
        lang
      );

    } catch (e) {}

    if (state.loaded) {

      buildLanguage();

    }

    // Sincronizar selector Shiny

    updateSelector();

    // Aplicar tradução

    if (
      lang !== 'pt' &&
      state.loaded
    ) {

      translateTree(document.body);

    } else if (lang === 'pt') {

      restoreTree(document.body);

    }

    // Comunicar alteração ao Shiny

    if (changed) {

      notifyShiny();

    }

  }

  // ==========================================================
  // 13. INICIALIZAÇÃO
  // ==========================================================

  function init() {

    startObserver();

    // --------------------------------------------------------
    // LIGAR SELECTOR SHINY
    // --------------------------------------------------------

    if (window.jQuery) {

      window.jQuery(document).on(
        'change.raizesAzuis',
        '#' + SHINY_INPUT,
        function () {

          var lang = this.value;

          if (validLang(lang)) {

            setLang(lang);

          }

        }
      );

    } else {

      document.addEventListener(
        'change',
        function (e) {

          if (
            e.target &&
            e.target.id === SHINY_INPUT
          ) {

            if (validLang(e.target.value)) {

              setLang(e.target.value);

            }

          }

        }
      );

    }

    // --------------------------------------------------------
    // RECUPERAR IDIOMA GUARDADO
    // --------------------------------------------------------

    var saved = 'pt';

    try {

      saved =
        window.localStorage.getItem(LS_KEY) || 'pt';

    } catch (e) {}

    if (!validLang(saved)) {

      saved = 'pt';

    }

    // --------------------------------------------------------
    // CARREGAR DICIONÁRIO
    // --------------------------------------------------------

    fetch(DICT_URL, {

      cache: 'no-cache'

    })

      .then(function (r) {

        if (!r.ok) {

          throw new Error(
            'Não foi possível carregar traducoes.json'
          );

        }

        return r.json();

      })

      .then(function (data) {

        if (
          !data ||
          !Array.isArray(data.entradas)
        ) {

          throw new Error(
            'Estrutura inválida do dicionário de traduções'
          );

        }

        state.lang = 'pt';

        build(data);

        // Aplicar idioma anteriormente guardado

        setLang(saved);

      })

      .catch(function (err) {

        if (window.console) {

          console.warn(
            '[i18n Raízes Azuis] Erro:',
            err
          );

        }

      });

  }

  // ==========================================================
  // 14. EVENTOS SHINY
  // ==========================================================

  document.addEventListener(
    'shiny:connected',
    function () {

      if (state.loaded) {

        notifyShiny();

      }

    }
  );

  // ==========================================================
  // 15. EXECUTAR INICIALIZAÇÃO
  // ==========================================================

  if (document.readyState === 'loading') {

    document.addEventListener(
      'DOMContentLoaded',
      init
    );

  } else {

    init();

  }

  // ==========================================================
  // 16. API PARA OUTROS SCRIPTS
  // ==========================================================

  window.RaizesAzuisI18n = {

    setLang: setLang,

    getLang: function () {

      return state.lang;

    },

    translate: function (s) {

      if (!state.loaded) {

        return String(s);

      }

      return translateString(
        String(s),
        false
      ) || String(s);

    },

    isLoaded: function () {

      return state.loaded;

    }

  };

})();
