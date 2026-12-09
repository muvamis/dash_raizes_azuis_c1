
# ==========================================================
# DASHBOARD SHINY — RAÍZES AZUIS
# OCEAN GUARD | 2026
# ==========================================================
# ============================================================
# CARREGAR VARIÁVEIS DE AMBIENTE
# ============================================================

# 1. PACOTES
# ==========================================================

pacotes <- c(
  "shiny",
  "bslib",
  "shinyjs",
  "waiter",
  "bsicons",
  "dplyr",
  "ggplot2",
  "plotly",
  "scales",
  "tidyr",
  "DT",
  "readxl",
  "writexl",
  "openxlsx",
  "lubridate",
  "stringr",
  "leaflet"
)

faltam <- pacotes[
  !vapply(pacotes, requireNamespace, logical(1), quietly = TRUE)
]

if (length(faltam) > 0) {
  stop(
    "Pacotes em falta: ",
    paste(faltam, collapse = ", "),
    ". Instale-os previamente."
  )
}

invisible(
  lapply(pacotes, library, character.only = TRUE)
)


# 2. CONFIGURAÇÃO
# ==========================================================

options(
  shiny.maxRequestSize = 30 * 1024^2
)


# 3. CORES INSTITUCIONAIS
# ==========================================================

COR_ROXO    <- "#8054A2"
COR_LARANJA <- "#F77333"
COR_VERDE   <- "#69C7BE"
COR_FUNDO   <- "#F5F3F4"
COR_AMARELO <- "#F9A825"
COR_AZUL    <- "#42A5F5"

COR_TEXTO   <- "#333333"
COR_BRANCO  <- "#FFFFFF"
COR_ESCURO  <- "#1F2136"


# 4. TEMA BSLIB
# ==========================================================

tema_ocean <- bs_theme(
  version = 5,
  bootswatch = "flatly",
  bg = COR_FUNDO,
  fg = COR_TEXTO,
  primary = COR_ROXO,
  secondary = COR_LARANJA,
  success = COR_VERDE,
  warning = COR_AMARELO,
  info = COR_AZUL
)


# 5. FUNÇÃO AUXILIAR DE TRADUÇÃO
# ==========================================================

tr <- function(texto) {
  texto
}


# ==========================================================
# 6. UI — ESTRUTURA PRINCIPAL
# ==========================================================

ui <- navbarPage(
  
  title = "Raízes Azuis",
  
  id = "menu_principal",
  
  theme = tema_ocean,
  
  collapsible = TRUE,
  
  inverse = FALSE,
  
  fluid = TRUE,
  
  
  # ========================================================
  # 7. CABEÇALHO — CSS E SISTEMA DE TRADUÇÃO
  # ========================================================
  
  header = tagList(
    
    tags$head(
      
      # SISTEMA DE TRADUÇÃO
      
      tags$script(
        src = "i18n/i18n.js"
      ),
      
      
      # ====================================================
      # CSS GERAL
      # ====================================================
      
      tags$style(HTML("

      /* ==========================================
         CONFIGURAÇÃO GERAL
      ========================================== */

      body {
        background-color: #F5F3F4;
        color: #333333;
        font-family: 'Segoe UI', Arial, sans-serif;
      }

      .container-fluid {
        padding-left: 20px;
        padding-right: 20px;
      }


      /* ==========================================
         NAVBAR PRINCIPAL
      ========================================== */

      .navbar {
        background-color: #8054A2 !important;
        border: none !important;
        border-radius: 0;
        margin-bottom: 0;
      }

      .navbar-brand,
      .navbar .nav-link,
      .navbar-nav .nav-link {
        color: #FFFFFF !important;
        font-weight: 600;
      }

      .navbar .nav-link:hover,
      .navbar .nav-link:focus {
        background-color: rgba(255,255,255,0.15) !important;
        color: #FFFFFF !important;
      }

      .navbar .nav-link.active {
        background-color: #6A438A !important;
        color: #FFFFFF !important;
      }


      /* ==========================================
         SELECTOR DE IDIOMAS
      ========================================== */

      .idioma-selector {
        display: flex;
        justify-content: flex-end;
        align-items: center;
        padding: 10px 20px;
        background-color: #FFFFFF;
      }

      .idioma-selector .form-group {
        margin-bottom: 0;
      }

      .idioma-selector select {
        background-color: #FFFFFF;
        color: #333333;
        font-weight: 600;
        border-radius: 6px;
        border: 1px solid #DDDDDD;
        min-width: 150px;
        cursor: pointer;
      }

      .idioma-selector select:focus {
        border-color: #8054A2;
        box-shadow: 0 0 0 0.2rem rgba(128,84,162,0.15);
      }


      /* ==========================================
         CONTEÚDO DOS SEPARADORES
      ========================================== */

      .tab-content {
        background-color: #FFFFFF;
        padding: 20px;
        border-radius: 10px;
        margin-top: 10px;
      }

      .nav-tabs .nav-link {
        color: #8054A2;
        font-weight: 600;
      }

      .nav-tabs .nav-link.active {
        background-color: #8054A2 !important;
        color: #FFFFFF !important;
        border-color: #8054A2 !important;
      }


      /* ==========================================
         CONTAINER DOS KPIs
      ========================================== */

      .value-box-container {
        display: grid;
        grid-template-columns: repeat(4, minmax(0, 1fr));
        gap: 18px;
        width: 100%;
        margin-top: 15px;
        margin-bottom: 20px;
        padding: 10px 0;
      }


     
/* ==========================================
   CARTÕES KPI — CORES COMPLETAS
========================================== */

.kpi-card {
  display: flex;
  align-items: center;
  justify-content: flex-start;
  gap: 15px;
  min-height: 110px;
  padding: 20px;
  border-radius: 12px;
  color: #FFFFFF;
  box-shadow: 0 3px 12px rgba(0,0,0,0.12);
  transition: transform 0.2s ease,
              box-shadow 0.2s ease;
}

.kpi-card:hover {
  transform: translateY(-4px);
  box-shadow: 0 6px 18px rgba(0,0,0,0.20);
}

/* CORES DE FUNDO */

.kpi-roxo {
  background-color: #8054A2;
}

.kpi-laranja {
  background-color: #F77333;
}

.kpi-verde {
  background-color: #4BAF9F;
}

.kpi-azul {
  background-color: #42A5F5;
}

.kpi-amarelo {
  background-color: #C58A00;
}

/* ÍCONES */

.kpi-icon {
  display: flex;
  align-items: center;
  justify-content: center;
  min-width: 48px;
  height: 48px;
  border-radius: 10px;
  background-color: rgba(255,255,255,0.20);
  font-size: 23px;
  color: #FFFFFF;
}

/* TEXTOS */

.kpi-number {
  font-size: 27px;
  font-weight: 800;
  line-height: 1.2;
  color: #FFFFFF;
  margin: 0;
}

.kpi-title {
  font-size: 13px;
  font-weight: 600;
  color: #FFFFFF;
  margin-top: 6px;
  margin-bottom: 0;
}


/* KPIs — três cartões por linha */
.value-box-container.kpi-tres {
  display: grid;
  grid-template-columns: repeat(3, minmax(0, 1fr));
  gap: 18px;
  width: 100%;
}

@media (max-width: 992px) {
  .value-box-container.kpi-tres {
    grid-template-columns: repeat(2, minmax(0, 1fr));
  }
}

@media (max-width: 576px) {
  .value-box-container.kpi-tres {
    grid-template-columns: 1fr;
  }
}


      /* ==========================================
         RESPONSIVIDADE
      ========================================== */

      @media (max-width: 992px) {

        .value-box-container {
          grid-template-columns: repeat(2, minmax(0, 1fr));
        }

      }

      @media (max-width: 576px) {

        .value-box-container {
          grid-template-columns: 1fr;
        }

        .idioma-selector {
          padding: 8px 12px;
        }

        .tab-content {
          padding: 10px;
        }

        .kpi-card {
          min-height: 90px;
        }

      }

      "))
      
    ),
    
    
    # ======================================================
    # 8. SELECTOR DE IDIOMAS
    # ======================================================
    
    fluidRow(
      
      column(
        width = 12,
        
        div(
          class = "idioma-selector",
          
          selectInput(
            inputId = "idioma_app",
            label = NULL,
            
            choices = c(
              "🇲🇿 Português" = "pt",
              "🇬🇧 English" = "en",
              "🇫🇷 Français" = "fr"
            ),
            
            selected = "pt",
            width = "150px",
            selectize = FALSE
          )
          
        )
      )
      
    )
    
  ),
  
  
  # ========================================================
  # 1. BASELINE & ENDLINE — TODOS OS INDICADORES
  # ========================================================
  
  tabPanel(
    
    "Avaliação Inicial e Final",
    
    sidebarLayout(
      
      sidebarPanel(
        
        selectInput(
          "filtro_tipo_avaliacao",
          "Avaliação:",
          choices = c(
            "Todos",
            sort(unique(Baseline_Raizes$Tipo_Avaliacao))
          ),
          selected = "Todos"
        ),
        
        selectInput(
          "filtro_local",
          "Distrito/Localidade:",
          choices = c(
            "Todos",
            sort(unique(Baseline_Raizes$Distrito_Localidade))
          ),
          selected = "Todos"
        ),
        
        selectInput(
          "filtro_comunidade",
          "Comunidade:",
          choices = c(
            "Todos",
            sort(unique(Baseline_Raizes$Comunidade))
          ),
          selected = "Todos"
        )
        
      ),
      
      
      mainPanel(
        
        # ====================================================
        # SEPARADORES INTERNOS
        # ====================================================
        
        tabsetPanel(
          
          
          # ==================================================
          # PERFIL
          # ==================================================
          
          tabPanel(
            
            "PERFIL",
            
            # KPIs DENTRO DO SEPARADOR PERFIL
            
            fluidRow(
              column(
                width = 12,
                
                div(
                  style = "
        padding: 15px 10px 25px 10px;
        margin-bottom: 20px;
      ",
                  uiOutput("kpi_agencia")
                )
              )
            ),
            
            br(),
            
            # LINHA 1 — SEXO E ESTADO CIVIL
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_sexo")
                ),
                
                plotlyOutput("grafico_sexo")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_estado_civil")
                ),
                
                plotlyOutput("grafico_estado_civil")
              )
              
            ),
            
            br(),
            
            # LINHA 2 — ACTIVIDADE NO MAR
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_actividade_mar")
                ),
                
                plotlyOutput("grafico_actividade_mar")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_actividade_mar_detalhe")
                ),
                
                plotlyOutput("grafico_actividade_mar_detalhe")
              )
              
            ),
            
            br(),
            
            # LINHA 3 — ACTIVIDADE FORA DO MAR
            # E ACTIVIDADE SECUNDÁRIA
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_actividade_fora_mar_detalhe")
                ),
                
                plotlyOutput(
                  "grafico_actividade_fora_mar_detalhe",
                  height = "450px"
                )
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_actividade_secundaria_mar")
                ),
                
                plotlyOutput(
                  "grafico_actividade_secundaria_mar",
                  height = "450px"
                )
              )
              
            )
            
          ),
          
          
          # ==================================================
          # TOMADA DE DECISÕES
          # ==================================================
          
          tabPanel(
            
            "TOMADA DE DECISÕES",
            
            fluidRow(
              
              column(
                12,
                
                div(
                  
                  style = "
                    background-color:#eef4fb;
                    border-left:5px solid #8054A2;
                    padding:15px;
                    border-radius:6px;
                    margin-bottom:25px;
                  ",
                  
                  tags$h4(
                    style = "margin-top:0; color:#8054A2;",
                    "TOMANDO DECISÕES"
                  ),
                  
                  tags$p(
                    "Abaixo, temos várias frases sobre a tomada de decisões. ",
                    "Nós gostaríamos de saber o quanto que você concorda com as frases a seguir, ",
                    "pensando em seus relacionamentos. Vamos usar uma escala de 1 até 5."
                  ),
                  
                  tags$p(
                    strong("Use a escala: "),
                    "1 = Discordo totalmente, ",
                    "2 = Discordo parcialmente, ",
                    "3 = Não concordo nem discordo, ",
                    "4 = Concordo parcialmente, ",
                    "5 = Concordo totalmente."
                  ),
                  
                  tags$p(
                    "Não existem respostas certas ou erradas e pedimos que responda ",
                    "de acordo com seus sentimentos."
                  )
                  
                )
                
              )
              
            ),
            
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_poder_decidir")
                ),
                
                plotlyOutput("grafico_poder_decidir_economica")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_poder_educacao")
                ),
                
                plotlyOutput("grafico_poder_educacao")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_decide_futuro_profissional")
                ),
                
                plotlyOutput("grafico_decide_futuro_profissional")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_decide_movimentos")
                ),
                
                plotlyOutput("grafico_decide_movimentos")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_decide_grandes_despesas")
                ),
                
                plotlyOutput("grafico_decide_grandes_despesas")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_decide_pequenas_despesas")
                ),
                
                plotlyOutput("grafico_decide_pequenas_despesas")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                12,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_quem_decide")
                ),
                
                plotlyOutput(
                  "grafico_quem_decide",
                  height = "650px"
                )
                
              )
              
            )
            
          ),
          
          
          # ==================================================
          # NORMAS SOCIAIS
          # ==================================================
          
          tabPanel(
            
            "NORMAS SOCIAIS",
            
            fluidRow(
              
              column(
                12,
                
                div(
                  
                  style = "
                    background-color:#eef4fb;
                    border-left:5px solid #8054A2;
                    padding:15px;
                    border-radius:6px;
                    margin-bottom:25px;
                  ",
                  
                  tags$h4(
                    style = "margin-top:0; color:#8054A2;",
                    "NORMAS SOCIAIS"
                  ),
                  
                  tags$p(
                    "Nesta secção, temos várias perguntas sobre as normas sociais ",
                    "e sobre as perceções relacionadas com os papéis de mulheres e homens ",
                    "na comunidade."
                  ),
                  
                  tags$p(
                    "Queremos saber como você percebe estas situações na sua comunidade, ",
                    "incluindo questões relacionadas com liderança, tomada de decisões, ",
                    "respeito e relações entre mulheres e homens."
                  ),
                  
                  tags$p(
                    strong("Não existem respostas certas ou erradas. "),
                    "Responda de acordo com a sua opinião, experiência e percepção ",
                    "sobre o que acontece na sua comunidade."
                  )
                  
                )
                
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_deseja_lideranca")
                ),
                
                plotlyOutput("grafico_deseja_lideranca")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_mulheres_lideranca")
                ),
                
                plotlyOutput("grafico_mulheres_lideranca")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_aprovaria_mulher_liderar")
                ),
                
                plotlyOutput("grafico_aprovaria_mulher_liderar")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_quantas_aprovariam_mulher")
                ),
                
                plotlyOutput("grafico_quantas_aprovariam_mulher")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_mulher_aceitar_violencia")
                ),
                
                plotlyOutput("grafico_mulher_aceitar_violencia")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_homem_bate_mulher")
                ),
                
                plotlyOutput("grafico_homem_bate_mulher")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_respeito_jovem")
                ),
                
                plotlyOutput("grafico_respeito_jovem")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_grupos_comunidade")
                ),
                
                plotlyOutput("grafico_grupos_comunidade")
              )
              
            )
            
          ),
          
          
          # ==================================================
          # CAPITAL SOCIAL E REDES
          # ==================================================
          
          tabPanel(
            
            "CAPITAL SOCIAL E REDES",
            
            fluidRow(
              
              column(
                12,
                
                div(
                  
                  style = "
                    background-color:#eef4fb;
                    border-left:5px solid #8054A2;
                    padding:15px;
                    border-radius:6px;
                    margin-bottom:25px;
                  ",
                  
                  tags$h4(
                    style = "margin-top:0; color:#8054A2;",
                    "CAPITAL SOCIAL E REDES"
                  ),
                  
                  tags$p(
                    "Abaixo, temos várias frases sobre a sua relação com outras pessoas ",
                    "e sobre o apoio que recebe das pessoas próximas."
                  ),
                  
                  tags$p(
                    "Queremos saber como você percebe as suas relações com amigos, ",
                    "familiares e outras pessoas da sua comunidade, incluindo as pessoas ",
                    "com quem pode conversar, partilhar problemas e receber apoio."
                  ),
                  
                  tags$p(
                    strong("Não existem respostas certas ou erradas. "),
                    "Responda de acordo com os seus sentimentos, experiências ",
                    "e relações com as pessoas à sua volta."
                  ),
                  
                  tags$p(
                    strong("Para as frases de concordância, use a escala: "),
                    "1 = Discordo totalmente, ",
                    "2 = Discordo parcialmente, ",
                    "3 = Não concordo, nem discordo, ",
                    "4 = Concordo parcialmente, ",
                    "5 = Concordo totalmente."
                  )
                  
                )
                
              )
              
            ),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_pessoas_falar_sozinha")
                ),
                
                plotlyOutput("grafico_pessoas_falar_sozinha")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_pessoas_discutir_problemas")
                ),
                
                plotlyOutput("grafico_pessoas_discutir_problemas")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_partilhar_alegrias")
                ),
                
                plotlyOutput("grafico_partilhar_alegrias")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_discutir_amigos")
                ),
                
                plotlyOutput("grafico_discutir_amigos")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_familiares_apoiam")
                ),
                
                plotlyOutput("grafico_familiares_apoiam")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_familia_apoia_decisao")
                ),
                
                plotlyOutput("grafico_familia_apoia_decisao")
              )
              
            )
            
          ),
          
          
          # ==================================================
          # AUTO-ESTIMA
          # ==================================================
          
          tabPanel(
            
            "AUTO-ESTIMA",
            
            fluidRow(
              
              column(
                12,
                
                div(
                  
                  style = "
                    background-color:#eef4fb;
                    border-left:5px solid #8054A2;
                    padding:15px;
                    border-radius:6px;
                    margin-bottom:25px;
                  ",
                  
                  tags$h4(
                    style = "margin-top:0; color:#8054A2;",
                    "AUTO-ESTIMA"
                  ),
                  
                  tags$p(
                    "Abaixo, temos várias frases sobre a forma como você se vê ",
                    "e sobre o valor que atribui a si mesma."
                  ),
                  
                  tags$p(
                    "Queremos saber como você se sente em relação às suas qualidades, ",
                    "ao seu valor pessoal e à forma como avalia a si mesma. ",
                    "Responda pensando nos seus próprios sentimentos e experiências."
                  ),
                  
                  tags$p(
                    strong("Não existem respostas certas ou erradas. "),
                    "Responda de acordo com aquilo que realmente pensa e sente sobre si mesma."
                  ),
                  
                  tags$p(
                    strong("Para as frases de concordância, use a escala: "),
                    "1 = Discordo totalmente, ",
                    "2 = Discordo parcialmente, ",
                    "3 = Não concordo, nem discordo, ",
                    "4 = Concordo parcialmente, ",
                    "5 = Concordo totalmente."
                  )
                  
                )
                
              )
              
            ),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_pessoa_valor")
                ),
                
                plotlyOutput("grafico_pessoa_valor")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_pessoa_nao_presta")
                ),
                
                plotlyOutput("grafico_pessoa_nao_presta")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_pessoa_fracassada")
                ),
                
                plotlyOutput("grafico_pessoa_fracassada")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_pessoa_boas_qualidades")
                ),
                
                plotlyOutput("grafico_pessoa_boas_qualidades")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_satisfeita_comigo")
                ),
                
                plotlyOutput("grafico_satisfeita_comigo")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_alcancar_objectivos")
                ),
                
                plotlyOutput("grafico_alcancar_objectivos")
              )
              
            )
            
          ),
          
          
          # ==================================================
          # AUTOEFICÁCIA
          # ==================================================
          
          tabPanel(
            
            "AUTOEFICÁCIA",
            
            fluidRow(
              
              column(
                12,
                
                div(
                  
                  style = "
                    background-color:#eef4fb;
                    border-left:5px solid #8054A2;
                    padding:15px;
                    border-radius:6px;
                    margin-bottom:25px;
                  ",
                  
                  tags$h4(
                    style = "margin-top:0; color:#8054A2;",
                    "AUTOEFICÁCIA"
                  ),
                  
                  tags$p(
                    "Nesta parte, temos várias situações do dia a dia e queremos saber ",
                    "até que ponto você acredita que consegue agir ou expressar-se ",
                    "nessas situações."
                  ),
                  
                  tags$p(
                    "Pense naquilo que você acredita que seria capaz de fazer, ",
                    "mesmo quando a situação envolve outras pessoas, discordância ",
                    "ou alguma dificuldade."
                  ),
                  
                  tags$p(
                    strong("Não existem respostas certas ou erradas. "),
                    "Escolha a opção que melhor representa aquilo que você acredita ",
                    "que consegue fazer."
                  ),
                  
                  tags$p(
                    strong("Use a escala de 1 a 5: "),
                    "1 = Definitivamente não posso fazer, ",
                    "2 = Provavelmente não posso fazer, ",
                    "3 = Talvez possa fazer, ",
                    "4 = Provavelmente posso fazer, ",
                    "5 = Completamente certa que posso fazer."
                  )
                  
                )
                
              )
              
            ),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_expressar_opiniao")
                ),
                
                plotlyOutput("grafico_expressar_opiniao")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_expressar_nao_concordando")
                ),
                
                plotlyOutput("grafico_expressar_nao_concordando")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_expressar_trabalho")
                ),
                
                plotlyOutput("grafico_expressar_trabalho")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_expressar_escola")
                ),
                
                plotlyOutput("grafico_expressar_escola")
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_defender_injusticas")
                ),
                
                plotlyOutput("grafico_defender_injusticas")
              ),
              
              column(
                6,
                
                div(
                  style = "background-color:#f5f3f4; padding:12px; border-radius:6px; margin-bottom:20px;",
                  uiOutput("leitura_expressar_infeliz")
                ),
                
                plotlyOutput("grafico_expressar_infeliz")
              )
              
            )
            
          )
          
        ) 
        
      )
      
    )
    
  ), 
  
  
  # ========================================================
  # OCEAN GUARD — DASHBOARD DE AMOSTRAGEM
  # ========================================================

  tabPanel(
    "Ocean Guard",
    
    sidebarLayout(
      
      # =====================================================
      # FILTROS
      # =====================================================
      
      sidebarPanel(
        
        width = 3,
        
        h4("Filtros de análise"),
        
        selectInput(
          "pescador",
          "Pescador:",
          choices = c(
            "Todos",
            sort(unique(na.omit(dados_ocean$pescador)))
          ),
          selected = "Todos"
        ),
        
        selectInput(
          "centro",
          "Local de Amostragem:",
          choices = c(
            "Todos",
            sort(unique(na.omit(dados_ocean$centro_pesca)))
          ),
          selected = "Todos"
        ),
        
        selectInput(
          "arte",
          "Tipo de Arte:",
          choices = c(
            "Todos",
            sort(unique(na.omit(dados_ocean$tipo_arte)))
          ),
          selected = "Todos"
        ),
        
        selectInput(
          "mare",
          "Tipo de Maré:",
          choices = c(
            "Todas",
            sort(unique(na.omit(dados_ocean$tipo_mare)))
          ),
          selected = "Todas"
        ),
        
        selectInput(
          "embarcacao",
          "Embarcação:",
          choices = c(
            "Todas",
            sort(unique(na.omit(dados_ocean$embarcacao)))
          ),
          selected = "Todas"
        ),
        
        hr(),
        
        actionButton(
          "limpar_filtros_ocean",
          "Limpar filtros",
          icon = icon("refresh"),
          class = "btn-primary",
          width = "100%"
        )
        
      ),
      
      # =====================================================
      # PAINEL PRINCIPAL
      # =====================================================
      
      mainPanel(
        
        width = 9,
        
        h3("Monitoria das Amostragens"),
        p("Raízes Azuis | Ocean Guard"),
        
        br(),
        
        tabsetPanel(
          
          # =================================================
          # TAB 1 — VISÃO GERAL
          # =================================================
          
          tabPanel(
            "Visão Geral",
            
            br(),
            
            # =================================================
            # KPIs — INDICADORES GERAIS
            # =================================================
            
            div(
              class = "value-box-container",
              
              # TOTAL DE AMOSTRAGENS
              div(
                class = "kpi-card kpi-roxo",
                
                div(
                  class = "kpi-icon",
                  icon("clipboard-list")
                ),
                
                div(
                  class = "kpi-content",
                  
                  h3(
                    class = "kpi-number",
                    textOutput("kpi_capturas", inline = TRUE)
                  ),
                  
                  p(
                    class = "kpi-title",
                    "Total de Amostragens"
                  )
                )
              ),
              
              # PESO TOTAL
              div(
                class = "kpi-card kpi-verde",
                
                div(
                  class = "kpi-icon",
                  icon("weight")
                ),
                
                div(
                  class = "kpi-content",
                  
                  h3(
                    class = "kpi-number",
                    textOutput("kpi_peso", inline = TRUE)
                  ),
                  
                  p(
                    class = "kpi-title",
                    "Peso Total (Kg)"
                  )
                )
              ),
              
              # ESPÉCIES IDENTIFICADAS
              div(
                class = "kpi-card kpi-laranja",
                
                div(
                  class = "kpi-icon",
                  icon("fish")
                ),
                
                div(
                  class = "kpi-content",
                  
                  h3(
                    class = "kpi-number",
                    textOutput("kpi_especies", inline = TRUE)
                  ),
                  
                  p(
                    class = "kpi-title",
                    "Espécies Identificadas"
                  )
                )
              ),
              
              # PESCADORES
              div(
                class = "kpi-card kpi-azul",
                
                div(
                  class = "kpi-icon",
                  icon("users")
                ),
                
                div(
                  class = "kpi-content",
                  
                  h3(
                    class = "kpi-number",
                    textOutput("kpi_pescadores", inline = TRUE)
                  ),
                  
                  p(
                    class = "kpi-title",
                    "Pescadores"
                  )
                )
              )
              
            ),
            
            br(),
            
            # GRÁFICO — DISTRIBUIÇÃO DAS CAPTURAS
            h4("Distribuição das Capturas por Espécie"),
            
            fluidRow(
              column(
                12,
                plotlyOutput(
                  "grafico_especies",
                  height = "450px"
                )
              )
            )
            
          ),
          
          # =================================================
          # TAB 3 — ACTIVIDADE PESQUEIRA
          # =================================================
          
          tabPanel(
            "Actividade Pesqueira",
            
            br(),
            
            h4("Características da Actividade Pesqueira"),
            
            fluidRow(
              
              column(
                6,
                plotlyOutput(
                  "grafico_artes",
                  height = "380px"
                )
              ),
              
              column(
                6,
                plotlyOutput(
                  "grafico_mare",
                  height = "380px"
                )
              )
              
            ),
            
            br(),
            
            fluidRow(
              
              column(
                6,
                plotlyOutput(
                  "grafico_embarcacao",
                  height = "380px"
                )
              ),
              
              column(
                6,
                plotlyOutput(
                  "grafico_pescadores",
                  height = "380px"
                )
              )
              
            )
            
          )
          
        )
        
      )
      
    )
  ),
  
  # ============================================================
  # PRESENÇAS PI
  # ============================================================
  
  tabPanel(
    title = tr("Presenças CCPS"),
    
    tabsetPanel(
      id = "tabs_presencas_pi",
      
      # --------------------------------------------------------
      # GERAIS
      # --------------------------------------------------------
      
      tabPanel(
        title = tr("Gerais"),
        
        uiOutput("ui_presencas_gerais")
      ),
      
      # --------------------------------------------------------
      # ACOMPANHAMENTO
      # --------------------------------------------------------
      
      tabPanel(
        title = tr("Acompanhamento"),
        
        uiOutput("ui_presencas_acompanhamento")
      )
    )
  ),   
  
  # ==========================================================
  # PÁGINA 5 - ADMIN
  # ==========================================================
  
  tabPanel(
    tagList(
      icon("tools"),
      "Administração"
    ),
    
    fluidPage(
      uiOutput("admin_ui")
    )
  )
  

)

# ==========================================================
# SERVER
# ==========================================================
server <- function(input, output, session) {

  
  
  # ==========================
  # DADOS FILTRADOS
  # ==========================
  dados <- reactive({
    
    df <- Baseline_Raizes
    
    if (input$filtro_tipo_avaliacao != "Todos") {
      df <- df %>%
        filter(Tipo_Avaliacao == input$filtro_tipo_avaliacao)
    }
    
    if (input$filtro_local != "Todos") {
      df <- df %>%
        filter(Distrito_Localidade == input$filtro_local)
    }
    
    if (input$filtro_comunidade != "Todos") {
      df <- df %>%
        filter(Comunidade == input$filtro_comunidade)
    }
    
    df
  })
  
  # ========================================================
  # ATUALIZAR COMUNIDADES DE ACORDO COM O DISTRITO/LOCALIDADE
  # ========================================================
  observeEvent(input$filtro_local, {
    
    if (input$filtro_local == "Todos") {
      
      comunidades <- Baseline_Raizes %>%
        pull(Comunidade) %>%
        unique() %>%
        sort()
      
    } else {
      
      comunidades <- Baseline_Raizes %>%
        filter(Distrito_Localidade == input$filtro_local) %>%
        pull(Comunidade) %>%
        unique() %>%
        sort()
    }
    
    updateSelectInput(
      session,
      "filtro_comunidade",
      choices = c("Todos", comunidades),
      selected = "Todos"
    )
  })
  
  # ========================================================
  # KPI DINÂMICOS
  # ========================================================
  
  # ============================================================
  # KPI — PERFIL DOS PARTICIPANTES
  # ============================================================
  
  output$kpi_agencia <- renderUI({
    
    df <- dados()
    
    # ==========================================================
    # TOTAL DE PARTICIPANTES ÚNICOS
    # ==========================================================
    
    total_participantes <- n_distinct(
      df$ID_MUVA,
      na.rm = TRUE
    )
    
    # ==========================================================
    # FUNÇÃO AUXILIAR — CARTÃO KPI
    # ==========================================================
    
    criar_kpi <- function(valor, titulo, icone, cor) {
      
      div(
        class = paste("kpi-card", cor),
        
        div(
          class = "kpi-icon",
          icon(icone)
        ),
        
        div(
          class = "kpi-content",
          
          h3(
            class = "kpi-number",
            format(valor, big.mark = " ", scientific = FALSE)
          ),
          
          p(
            class = "kpi-title",
            tr(titulo)
          )
        )
      )
    }
    
    
    # ==========================================================
    # SE TODOS OS DISTRITOS ESTIVEREM SELECCIONADOS
    # ==========================================================
    
    if (input$filtro_local == "Todos") {
      
      totais_local <- Baseline_Raizes %>%
        
        group_by(Distrito_Localidade) %>%
        
        summarise(
          Total = n_distinct(ID_MUVA, na.rm = TRUE),
          .groups = "drop"
        ) %>%
        
        filter(
          !is.na(Distrito_Localidade)
        ) %>%
        
        arrange(Distrito_Localidade)
      
      
      # PRIMEIRO LOCAL
      
      total_1 <- if (nrow(totais_local) >= 1) {
        totais_local$Total[1]
      } else {
        0
      }
      
      nome_1 <- if (nrow(totais_local) >= 1) {
        totais_local$Distrito_Localidade[1]
      } else {
        "Local 1"
      }
      
      
      # SEGUNDO LOCAL
      
      total_2 <- if (nrow(totais_local) >= 2) {
        totais_local$Total[2]
      } else {
        0
      }
      
      nome_2 <- if (nrow(totais_local) >= 2) {
        totais_local$Distrito_Localidade[2]
      } else {
        "Local 2"
      }
      
      
      # ========================================================
      # APRESENTAÇÃO DOS KPIs
      # ========================================================
      
      div(
        class = "value-box-container",
        
        criar_kpi(
          total_participantes,
          "Participantes",
          "users",
          "kpi-verde"
        ),
        
        criar_kpi(
          total_1,
          nome_1,
          "map-marker-alt",
          "kpi-roxo"
        ),
        
        criar_kpi(
          total_2,
          nome_2,
          "map-marker-alt",
          "kpi-laranja"
        )
        
      )
      
      
    } else {
      
      # ========================================================
      # DISTRITO/LOCALIDADE SELECCIONADO
      # ========================================================
      
      feminino <- df %>%
        
        filter(
          !is.na(Sexo),
          str_to_upper(str_squish(Sexo)) == "FEMININO"
        ) %>%
        
        summarise(
          Total = n_distinct(ID_MUVA, na.rm = TRUE)
        ) %>%
        
        pull(Total)
      
      
      masculino <- df %>%
        
        filter(
          !is.na(Sexo),
          str_to_upper(str_squish(Sexo)) == "MASCULINO"
        ) %>%
        
        summarise(
          Total = n_distinct(ID_MUVA, na.rm = TRUE)
        ) %>%
        
        pull(Total)
      
      
      # ========================================================
      # APRESENTAÇÃO DOS KPIs
      # ========================================================
      
      div(
        class = "value-box-container",
        
        criar_kpi(
          total_participantes,
          input$filtro_local,
          "users",
          "kpi-verde"
        ),
        
        criar_kpi(
          feminino,
          "Feminino",
          "venus",
          "kpi-roxo"
        ),
        
        criar_kpi(
          masculino,
          "Masculino",
          "mars",
          "kpi-laranja"
        )
        
      )
      
    }
    
  })
  
  # ========================================================
  # PERFIL
  # ========================================================
  output$grafico_sexo <- renderPlotly({
    
    df <- dados()
    
    req("Sexo" %in% colnames(df))
    req("ID_MUVA" %in% colnames(df))
    req(nrow(df) > 0)
    
    # ==========================================
    # REMOVER DUPLICADOS POR ID_MUVA
    # ==========================================
    
    df_distinct <- df %>%
      filter(
        !is.na(ID_MUVA),
        ID_MUVA != "",
        !is.na(Sexo),
        Sexo != ""
      ) %>%
      distinct(ID_MUVA, .keep_all = TRUE)
    
    req(nrow(df_distinct) > 0)
    
    # ==========================================
    # RESUMO POR SEXO
    # ==========================================
    
    df_resumo <- df_distinct %>%
      group_by(Sexo) %>%
      summarise(
        Total = n_distinct(ID_MUVA),
        .groups = "drop"
      ) %>%
      mutate(
        Percentagem = round(Total / sum(Total) * 100, 1),
        label = paste0(Sexo, ": ", Percentagem, "%")
      )
    
    # ==========================================
    # GRÁFICO
    # ==========================================
    
    plot_ly(
      data = df_resumo,
      labels = ~Sexo,
      values = ~Total,
      type = "pie",
      textinfo = "percent",
      insidetextorientation = "radial",
      hole = 0.55,
      marker = list(
        colors = c("#9442d4", "#ff7f0e"),
        line = list(color = "#FFFFFF", width = 2)
      )
    ) %>%
      layout(
        title = "",
        showlegend = TRUE,
        paper_bgcolor = "#f5f3f4",
        plot_bgcolor = "#f5f3f4"
      )
  })
  
  # ========================================================
  # LEITURA AUTOMÁTICA - SEXO (DISTINCT ID_MUVA)
  # ========================================================
  
  output$leitura_sexo <- renderUI({
    
    df <- dados()
    
    req(nrow(df) > 0)
    req("ID_MUVA" %in% colnames(df))
    req("Sexo" %in% colnames(df))
    
    # ==========================================
    # REMOVER DUPLICADOS POR ID_MUVA
    # ==========================================
    
    df_distinct <- df %>%
      filter(
        !is.na(ID_MUVA),
        ID_MUVA != "",
        !is.na(Sexo),
        Sexo != ""
      ) %>%
      distinct(ID_MUVA, .keep_all = TRUE)
    
    req(nrow(df_distinct) > 0)
    
    # ==========================================
    # RESUMO POR SEXO
    # ==========================================
    
    resumo <- df_distinct %>%
      group_by(Sexo) %>%
      summarise(
        Total = n_distinct(ID_MUVA),
        .groups = "drop"
      ) %>%
      mutate(
        Percentagem = round(Total / sum(Total) * 100, 1)
      )
    
    # ==========================================
    # CONSTRUIR TEXTO
    # ==========================================
    
    textos <- paste0(
      "<b>", resumo$Sexo, "</b>: ",
      resumo$Total, " participante(s) (",
      resumo$Percentagem, "%)"
    )
    
    div(
      class = "box-leitura",
      HTML(
        paste0(
          "<b>Sexo:</b> A distribuição dos participantes por sexo é composta por ",
          paste(textos, collapse = "; "),
          "."
        )
      )
    )
  })
  
  # ========================================================
  # GRÁFICO - ESTADO CIVIL (DISTINCT ID_MUVA)
  # ========================================================
  
  output$grafico_estado_civil <- renderPlotly({
    
    df <- dados()
    
    req("Estado_Civil" %in% colnames(df))
    req("ID_MUVA" %in% colnames(df))
    req(nrow(df) > 0)
    
    # Remover duplicados por ID_MUVA
    df_distinct <- df %>%
      filter(
        !is.na(ID_MUVA),
        ID_MUVA != "",
        !is.na(Estado_Civil),
        Estado_Civil != ""
      ) %>%
      distinct(ID_MUVA, .keep_all = TRUE)
    
    req(nrow(df_distinct) > 0)
    
    # Resumo
    df_resumo <- df_distinct %>%
      group_by(Estado_Civil) %>%
      summarise(
        Total = n_distinct(ID_MUVA),
        .groups = "drop"
      ) %>%
      mutate(
        Percentagem = round(Total / sum(Total) * 100, 1),
        label = paste0(Estado_Civil, ": ", Percentagem, "%")
      )
    
    # Gráfico
    plot_ly(
      data = df_resumo,
      labels = ~Estado_Civil,
      values = ~Total,
      type = "pie",
      textinfo = "percent",
      insidetextorientation = "radial",
      hole = 0.55,
      marker = list(
        colors = c('#69C7BE', '#ffc107', '#1f77b4', '#8D6E63'),
        line = list(color = "#FFFFFF", width = 2)
      )
    ) %>%
      layout(
        title = "",
        showlegend = TRUE,
        paper_bgcolor = "#f5f3f4",
        plot_bgcolor = "#f5f3f4"
      )
  })
  
  # ========================================================
  # LEITURA AUTOMÁTICA - ESTADO CIVIL (DISTINCT ID_MUVA)
  # ========================================================
  
  output$leitura_estado_civil <- renderUI({
    
    df <- dados()
    
    req(nrow(df) > 0)
    req("ID_MUVA" %in% colnames(df))
    req("Estado_Civil" %in% colnames(df))
    
    # Remover duplicados por ID_MUVA
    df_distinct <- df %>%
      filter(
        !is.na(ID_MUVA),
        ID_MUVA != "",
        !is.na(Estado_Civil),
        Estado_Civil != ""
      ) %>%
      distinct(ID_MUVA, .keep_all = TRUE)
    
    req(nrow(df_distinct) > 0)
    
    # Resumo
    resumo <- df_distinct %>%
      group_by(Estado_Civil) %>%
      summarise(
        Total = n_distinct(ID_MUVA),
        .groups = "drop"
      ) %>%
      mutate(
        Percentagem = round(Total / sum(Total) * 100, 1)
      ) %>%
      arrange(desc(Total))
    
    # Construir textos
    textos <- paste0(
      "<b>", resumo$Estado_Civil, "</b>: ",
      resumo$Total, " participante(s) (",
      resumo$Percentagem, "%)"
    )
    
    div(
      class = "box-leitura",
      HTML(
        paste0(
          "<b>Estado Civil:</b> Em relação ao estado civil, ",
          paste(textos, collapse = "; "),
          "."
        )
      )
    )
  })
  
  
  # ========================================================
  # GRÁFICO - ACTIVIDADE LIGADA AO MAR
  # EMPILHADO A 100%: SIM / NÃO
  # COMPARAÇÃO BASELINE VS ENDLINE POR SEXO
  # DISTINCT ID_MUVA
  # ========================================================
  
  output$grafico_actividade_mar <- renderPlotly({
    
    df <- dados()
    
    req(nrow(df) > 0)
    req(all(c(
      "ID_MUVA",
      "Tipo_Avaliacao",
      "Sexo",
      "Principal_Actividade_Esta_Ligada_Mar"
    ) %in% colnames(df)))
    
    # ==========================================
    # 1. LIMPEZA E NORMALIZAÇÃO
    # ==========================================
    
    df_distinct <- df %>%
      filter(
        !is.na(ID_MUVA),
        ID_MUVA != "",
        !is.na(Tipo_Avaliacao),
        !is.na(Sexo),
        Sexo != ""
      ) %>%
      mutate(
        Tipo_Avaliacao = str_to_title(
          str_squish(Tipo_Avaliacao)
        ),
        Sexo = str_to_title(
          str_squish(Sexo)
        ),
        Resposta = str_to_title(
          str_squish(Principal_Actividade_Esta_Ligada_Mar)
        )
      ) %>%
      filter(
        Tipo_Avaliacao %in% c("Baseline", "Endline"),
        Resposta %in% c("Sim", "Não")
      ) %>%
      distinct(
        ID_MUVA,
        Tipo_Avaliacao,
        .keep_all = TRUE
      )
    
    req(nrow(df_distinct) > 0)
    
    # ==========================================
    # 2. RESUMO POR AVALIAÇÃO, SEXO E RESPOSTA
    # ==========================================
    
    df_resumo <- df_distinct %>%
      count(
        Tipo_Avaliacao,
        Sexo,
        Resposta,
        name = "Total"
      ) %>%
      group_by(
        Tipo_Avaliacao,
        Sexo
      ) %>%
      mutate(
        Total_Geral = sum(Total),
        Percentagem = round(
          Total / Total_Geral * 100,
          1
        ),
        label = paste0(
          Total,
          "\n(",
          Percentagem,
          "%)"
        )
      ) %>%
      ungroup()
    
    # ==========================================
    # 3. ORDENAR CATEGORIAS
    # ==========================================
    
    df_resumo <- df_resumo %>%
      mutate(
        Tipo_Avaliacao = factor(
          Tipo_Avaliacao,
          levels = c("Baseline", "Endline")
        ),
        Resposta = factor(
          Resposta,
          levels = c("Não", "Sim")
        )
      )
    
    # ==========================================
    # 4. GRÁFICO EMPILHADO A 100%
    # ==========================================
    
    p <- ggplot(
      df_resumo,
      aes(
        x = Tipo_Avaliacao,
        y = Percentagem,
        fill = Resposta,
        text = paste0(
          "Avaliação: ", Tipo_Avaliacao,
          "<br>Sexo: ", Sexo,
          "<br>Resposta: ", Resposta,
          "<br>Total: ", Total,
          "<br>Total de respostas: ", Total_Geral,
          "<br>Percentagem: ", Percentagem, "%"
        )
      )
    ) +
      
      geom_col(
        width = 0.65
      ) +
      
      geom_text(
        aes(label = label),
        position = position_stack(vjust = 0.5),
        size = 3.5,
        colour = "#333333"
      ) +
      
      facet_wrap(~Sexo) +
      
      scale_y_continuous(
        limits = c(0, 100),
        breaks = seq(0, 100, 20),
        labels = function(x) paste0(x, "%"),
        expand = c(0, 0)
      ) +
      
      scale_x_discrete(
        limits = c("Baseline", "Endline")
      ) +
      
      scale_fill_manual(
        values = c(
          "Não" = "#69C7BE",
          "Sim" = "#ffc107"
        ),
        drop = FALSE
      ) +
      
      labs(
        x = "Tipo de Avaliação",
        y = "Percentagem",
        fill = "Resposta"
      ) +
      
      theme_minimal() +
      
      theme(
        plot.background = element_rect(
          fill = "#f5f3f4",
          colour = NA
        ),
        panel.background = element_rect(
          fill = "#f5f3f4",
          colour = NA
        ),
        strip.text = element_text(
          face = "bold",
          size = 12
        ),
        axis.text = element_text(
          size = 10
        ),
        axis.title = element_text(
          size = 11
        ),
        legend.position = "bottom",
        panel.grid.minor = element_blank()
      )
    
    # ==========================================
    # 5. CONVERTER PARA PLOTLY
    # ==========================================
    
    ggplotly(
      p,
      tooltip = "text"
    ) %>%
      layout(
        paper_bgcolor = "#f5f3f4",
        plot_bgcolor = "#f5f3f4",
        yaxis = list(
          range = c(0, 100),
          ticksuffix = "%",
          dtick = 20
        ),
        legend = list(
          orientation = "h",
          x = 0.35,
          y = -0.15
        )
      )
  })
  
  # ========================================================
  # LEITURA AUTOMÁTICA - ACTIVIDADE LIGADA AO MAR
  # COMPARAÇÃO BASELINE VS ENDLINE
  # DISTINCT ID_MUVA
  # ========================================================
  
  output$leitura_actividade_mar <- renderUI({
    
    df <- dados()
    
    req(nrow(df) > 0)
    req(all(c(
      "ID_MUVA",
      "Tipo_Avaliacao",
      "Sexo",
      "Principal_Actividade_Esta_Ligada_Mar"
    ) %in% colnames(df)))
    
    # ==========================================
    # 1. LIMPEZA E NORMALIZAÇÃO
    # ==========================================
    
    df_distinct <- df %>%
      filter(
        !is.na(ID_MUVA),
        ID_MUVA != "",
        !is.na(Tipo_Avaliacao),
        !is.na(Sexo),
        Sexo != ""
      ) %>%
      mutate(
        Tipo_Avaliacao = str_to_title(
          str_squish(Tipo_Avaliacao)
        ),
        Sexo = str_to_title(
          str_squish(Sexo)
        ),
        Resposta = str_to_title(
          str_squish(Principal_Actividade_Esta_Ligada_Mar)
        )
      ) %>%
      filter(
        Tipo_Avaliacao %in% c("Baseline", "Endline"),
        Resposta %in% c("Sim", "Não")
      ) %>%
      distinct(
        ID_MUVA,
        Tipo_Avaliacao,
        .keep_all = TRUE
      )
    
    req(nrow(df_distinct) > 0)
    
    # ==========================================
    # 2. RESUMO
    # ==========================================
    
    resumo <- df_distinct %>%
      count(
        Tipo_Avaliacao,
        Sexo,
        Resposta,
        name = "Total"
      ) %>%
      group_by(
        Tipo_Avaliacao,
        Sexo
      ) %>%
      mutate(
        Total_Geral = sum(Total),
        Percentagem = round(
          Total / Total_Geral * 100,
          1
        )
      ) %>%
      ungroup() %>%
      arrange(
        factor(
          Tipo_Avaliacao,
          levels = c("Baseline", "Endline")
        ),
        Sexo,
        Resposta
      )
    
    # ==========================================
    # 3. CONSTRUIR TEXTOS
    # ==========================================
    
    textos <- resumo %>%
      mutate(
        texto = paste0(
          "<b>",
          Tipo_Avaliacao,
          " – ",
          Sexo,
          "</b>: ",
          Resposta,
          " = ",
          Total,
          " participante(s) (",
          Percentagem,
          "%)"
        )
      ) %>%
      pull(texto)
    
    # ==========================================
    # 4. APRESENTAR LEITURA
    # ==========================================
    
    div(
      class = "box-leitura",
      HTML(
        paste0(
          "<b>Actividade ligada ao Mar:</b> ",
          "A comparação entre Baseline e Endline demonstra a seguinte distribuição das respostas por sexo: ",
          paste(textos, collapse = "; "),
          "."
        )
      )
    )
  })
   
  
  # ============================================================
  # GRÁFICO - ACTIVIDADES LIGADAS AO MAR
  # COMPARAÇÃO BASELINE E ENDLINE
  # ============================================================
  
  output$grafico_actividade_mar_detalhe <- renderPlotly({
    
    df <- dados()
    
    req(nrow(df) > 0)
    
    # ----------------------------------------------------------
    # Preparar dados
    # ----------------------------------------------------------
    
    df_resumo <- df %>%
      filter(
        !is.na(Actividade_Mar),
        Actividade_Mar != "",
        !is.na(Tipo_Avaliacao),
        Tipo_Avaliacao != ""
      ) %>%
      mutate(
        Tipo_Avaliacao = case_when(
          str_to_lower(Tipo_Avaliacao) == "baseline" ~ "Baseline",
          str_to_lower(Tipo_Avaliacao) == "endline" ~ "Endline",
          TRUE ~ NA_character_
        ),
        
        Actividade = case_when(
          str_detect(str_to_lower(Actividade_Mar), "marisqueira") ~ "Marisqueira",
          str_detect(str_to_lower(Actividade_Mar), "outra") ~ "Outra",
          str_detect(str_to_lower(Actividade_Mar), "pesca") ~ "Pesca artesanal",
          str_detect(str_to_lower(Actividade_Mar), "turismo") ~ "Turismo do mar",
          str_detect(str_to_lower(Actividade_Mar), "vendedora") ~ "Venda de peixe/marisco",
          TRUE ~ Actividade_Mar
        )
      ) %>%
      filter(!is.na(Tipo_Avaliacao)) %>%
      count(
        Tipo_Avaliacao,
        Actividade,
        name = "Total"
      ) %>%
      group_by(Tipo_Avaliacao) %>%
      mutate(
        Percentagem = Total / sum(Total) * 100,
        label = paste0(
          round(Percentagem, 1),
          "% (n=", Total, ")"
        ),
        tooltip = paste0(
          "Avaliação: ", Tipo_Avaliacao,
          "<br>Actividade: ", Actividade,
          "<br>Participantes: ", Total,
          "<br>Percentagem: ", round(Percentagem, 1), "%"
        )
      ) %>%
      ungroup()
    
    req(nrow(df_resumo) > 0)
    
    # Ordenar actividades pelo total geral
    ordem <- df_resumo %>%
      group_by(Actividade) %>%
      summarise(Total_Geral = sum(Total), .groups = "drop") %>%
      arrange(Total_Geral) %>%
      pull(Actividade)
    
    df_resumo <- df_resumo %>%
      mutate(
        Actividade = factor(Actividade, levels = ordem),
        Tipo_Avaliacao = factor(
          Tipo_Avaliacao,
          levels = c("Baseline", "Endline")
        )
      )
    
    # ----------------------------------------------------------
    # Gráfico
    # ----------------------------------------------------------
    
    p <- ggplot(
      df_resumo,
      aes(
        x = Percentagem,
        y = Actividade,
        fill = Tipo_Avaliacao,
        text = tooltip
      )
    ) +
      
      geom_col(
        position = position_dodge(width = 0.8),
        width = 0.7
      ) +
      
      geom_text(
        aes(label = label),
        position = position_dodge(width = 0.8),
        hjust = -0.12,
        size = 3.2
      ) +
      
      scale_fill_manual(
        values = c(
          "Baseline" = "#69C7BE",
          "Endline" = "#F77333"
        )
      ) +
      
      scale_x_continuous(
        limits = c(0, 100),
        breaks = seq(0, 100, 20),
        labels = function(x) paste0(x, "%"),
        expand = expansion(mult = c(0, 0.02))
      ) +
      
      labs(
        title = "",
        x = "Percentagem de participantes (%)",
        y = "",
        fill = "Tipo de Avaliação"
      ) +
      
      theme_minimal() +
      
      theme(
        plot.background = element_rect(
          fill = "#f5f3f4",
          colour = NA
        ),
        
        panel.background = element_rect(
          fill = "#f5f3f4",
          colour = NA
        ),
        
        panel.grid.major.y = element_blank(),
        panel.grid.minor = element_blank(),
        
        axis.text.y = element_text(size = 10),
        axis.text.x = element_text(size = 9),
        
        legend.position = "bottom",
        legend.title = element_text(size = 10),
        legend.text = element_text(size = 10),
        
        plot.margin = margin(10, 35, 10, 10)
      )
    
    # ----------------------------------------------------------
    # Plotly
    # ----------------------------------------------------------
    
    ggplotly(
      p,
      tooltip = "text"
    ) %>%
      layout(
        paper_bgcolor = "#f5f3f4",
        plot_bgcolor = "#f5f3f4",
        legend = list(
          orientation = "h",
          x = 0.3,
          y = -0.2
        )
      )
  })
  
   
  
  # ============================================================
  # TEXTO DE LEITURA - ACTIVIDADES LIGADAS AO MAR
  # COMPARAÇÃO BASELINE E ENDLINE
  # ============================================================
  
  output$leitura_actividade_mar_detalhe <- renderUI({
    
    df <- dados()
    
    req(nrow(df) > 0)
    
    # ----------------------------------------------------------
    # Preparar dados
    # ----------------------------------------------------------
    
    resumo <- df %>%
      filter(
        !is.na(Actividade_Mar),
        Actividade_Mar != "",
        !is.na(Tipo_Avaliacao),
        Tipo_Avaliacao != ""
      ) %>%
      mutate(
        Tipo_Avaliacao = case_when(
          str_to_lower(Tipo_Avaliacao) == "baseline" ~ "Baseline",
          str_to_lower(Tipo_Avaliacao) == "endline" ~ "Endline",
          TRUE ~ NA_character_
        ),
        
        Actividade = case_when(
          str_detect(str_to_lower(Actividade_Mar), "marisqueira") ~ "Marisqueira",
          str_detect(str_to_lower(Actividade_Mar), "outra") ~ "Outra",
          str_detect(str_to_lower(Actividade_Mar), "pesca") ~ "Pesca artesanal",
          str_detect(str_to_lower(Actividade_Mar), "turismo") ~ "Turismo do mar",
          str_detect(str_to_lower(Actividade_Mar), "vendedora") ~ "Venda de peixe/marisco",
          TRUE ~ Actividade_Mar
        )
      ) %>%
      filter(!is.na(Tipo_Avaliacao)) %>%
      count(
        Tipo_Avaliacao,
        Actividade,
        name = "Total"
      ) %>%
      group_by(Tipo_Avaliacao) %>%
      mutate(
        Percentagem = Total / sum(Total) * 100
      ) %>%
      ungroup()
    
    req(nrow(resumo) > 0)
    
    # ----------------------------------------------------------
    # Funções auxiliares
    # ----------------------------------------------------------
    
    formatar_percentagem <- function(x) {
      paste0(
        formatC(
          x,
          format = "f",
          digits = 1,
          decimal.mark = ","
        ),
        "%"
      )
    }
    
    # ----------------------------------------------------------
    # Função para gerar leitura por avaliação
    # ----------------------------------------------------------
    
    gerar_leitura <- function(tipo) {
      
      dados_tipo <- resumo %>%
        filter(Tipo_Avaliacao == tipo) %>%
        arrange(desc(Total))
      
      if (nrow(dados_tipo) == 0) {
        return(
          paste0(
            "<b>", tr(tipo), ":</b> ",
            tr("Sem dados disponíveis"),
            "."
          )
        )
      }
      
      maior <- dados_tipo %>%
        slice(1)
      
      textos <- dados_tipo %>%
        mutate(
          texto = paste0(
            "<b>",
            tr(Actividade),
            "</b>: ",
            Total,
            " ",
            tr("participante(s)"),
            " (",
            formatar_percentagem(Percentagem),
            ")"
          )
        ) %>%
        pull(texto)
      
      paste0(
        "<b>",
        tr(tipo),
        ":</b> ",
        
        tr("A actividade mais frequente é"),
        " <b>",
        tr(maior$Actividade),
        "</b>, ",
        
        tr("com"),
        " ",
        maior$Total,
        " ",
        tr("participante(s)"),
        " (",
        formatar_percentagem(maior$Percentagem),
        "). ",
        
        tr("A distribuição das actividades é:"),
        " ",
        
        paste(textos, collapse = "; "),
        "."
      )
    }
    
    # ----------------------------------------------------------
    # Leitura final
    # ----------------------------------------------------------
    
    leitura_baseline <- gerar_leitura("Baseline")
    leitura_endline <- gerar_leitura("Endline")
    
    div(
      class = "box-leitura",
      
      HTML(
        paste0(
          "<b>",
          tr("Qual é a sua actividade principal ligada ao mar?:"),
          "</b><br><br>",
          
          leitura_baseline,
          
          "<br><br>",
          
          leitura_endline
        )
      )
    )
  })
  
  # 
  # # ============================================================
  # # GRÁFICO - ACTIVIDADE SECUNDÁRIA LIGADA AO MAR
  # # COMPARAÇÃO BASELINE E ENDLINE
  # # ============================================================
  # 
  # 
  #   
  #   # ============================================================
  #   # FUNÇÃO - CLASSIFICAR E ENCURTAR ACTIVIDADES
  #   # ============================================================
  #   
  #   classificar_actividade_mar <- function(x) {
  #     
  #     x_lower <- stringr::str_to_lower(stringr::str_squish(x))
  #     
  #     dplyr::case_when(
  #       
  #       is.na(x) | x == "" ~ NA_character_,
  #       
  #       # Actividades secundárias ligadas ao mar
  #       stringr::str_detect(
  #         x_lower,
  #         "não|nenhuma"
  #       ) ~ "Não tem actividade secundária",
  #       
  #       # Comércio informal - distinguir da venda de peixe
  #       stringr::str_detect(
  #         x_lower,
  #         "barraca|negócio no mercado|negocio no mercado|venda ambulante"
  #       ) ~ "Comércio informal",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "vendo peixe|vendo.*marisco|venda.*peixe|venda.*marisco"
  #       ) ~ "Venda de peixe/marisco",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "apanhar marisco|apanha.*marisco"
  #       ) ~ "Apanha de marisco",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "turismo"
  #       ) ~ "Turismo do mar",
  #       
  #       # Outras actividades económicas
  #       stringr::str_detect(
  #         x_lower,
  #         "galinhas|patos|cabritos|gado"
  #       ) ~ "Criação de animais",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "emprego com contrato|empresa|escola|hospital|ong|governo|banco"
  #       ) ~ "Emprego formal",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "estudante"
  #       ) ~ "Estudante",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "sem trabalho|à procura de trabalho|a procura de trabalho"
  #       ) ~ "Sem trabalho",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "cabeleireira|costureira|cozinheira|restauração|restauracao|moagem|transporte|pedreiro|serralheiro"
  #       ) ~ "Prestação de serviços",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "machamba|agricultura|milho|mandioca|hortícolas|horticolas|coqueiros"
  #       ) ~ "Agricultura",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "outra"
  #       ) ~ "Outra actividade",
  #       
  #       TRUE ~ x
  #     )
  #   }
  #   
  #   
  #   # ============================================================
  #   # FUNÇÃO — ENCURTAR ACTIVIDADE SECUNDÁRIA LIGADA AO MAR
  #   # ============================================================
  #   
  #   encurtar_actividade_secundaria_mar <- function(x) {
  #     
  #     x_lower <- stringr::str_to_lower(
  #       stringr::str_squish(as.character(x))
  #     )
  #     
  #     dplyr::case_when(
  #       is.na(x) | x == "" ~ NA_character_,
  #       
  #       stringr::str_detect(x_lower, "não|nenhuma") ~
  #         "Sem actividade",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "vendo peixe|vendo.*marisco|venda"
  #       ) ~ "Venda de pescado",
  #       
  #       stringr::str_detect(
  #         x_lower,
  #         "apanhar marisco|apanha.*marisco"
  #       ) ~ "Apanha de marisco",
  #       
  #       stringr::str_detect(x_lower, "turismo") ~
  #         "Turismo marítimo",
  #       
  #       TRUE ~ stringr::str_squish(as.character(x))
  #     )
  #   }
  #   
  #   
  #   # ============================================================
  #   # GRÁFICO — ACTIVIDADE SECUNDÁRIA LIGADA AO MAR
  #   # COMPARAÇÃO BASELINE E ENDLINE
  #   # ============================================================
  #   
  #   output$grafico_actividade_secundaria_mar <- renderPlotly({
  #     
  #     df <- dados()
  #     
  #     req(nrow(df) > 0)
  #     
  #     # ----------------------------------------------------------
  #     # 1. PREPARAR DADOS
  #     # ----------------------------------------------------------
  #     
  #     df_resumo <- df %>%
  #       filter(
  #         !is.na(Outra_Act_Fora_Mar),
  #         Outra_Act_Fora_Mar != "",
  #         !is.na(Tipo_Avaliacao),
  #         Tipo_Avaliacao != ""
  #       ) %>%
  #       mutate(
  #         Tipo_Avaliacao = case_when(
  #           str_to_lower(Tipo_Avaliacao) == "baseline" ~ "Baseline",
  #           str_to_lower(Tipo_Avaliacao) == "endline" ~ "Endline",
  #           TRUE ~ NA_character_
  #         ),
  #         
  #         Actividade = encurtar_actividade_secundaria_mar(
  #           Outra_Act_Fora_Mar
  #         )
  #       ) %>%
  #       filter(
  #         !is.na(Tipo_Avaliacao),
  #         !is.na(Actividade),
  #         Actividade != ""
  #       ) %>%
  #       count(
  #         Tipo_Avaliacao,
  #         Actividade,
  #         name = "Total"
  #       ) %>%
  #       group_by(Tipo_Avaliacao) %>%
  #       mutate(
  #         Percentagem = Total / sum(Total) * 100,
  #         
  #         label = paste0(
  #           formatC(
  #             Percentagem,
  #             format = "f",
  #             digits = 1,
  #             decimal.mark = ","
  #           ),
  #           "% (n=", Total, ")"
  #         ),
  #         
  #         tooltip = paste0(
  #           tr("Tipo de Avaliação"), ": ",
  #           tr(Tipo_Avaliacao),
  #           "<br>",
  #           tr("Actividade"), ": ",
  #           tr(Actividade),
  #           "<br>",
  #           tr("Número de participantes"), ": ",
  #           Total,
  #           "<br>",
  #           tr("Percentagem"), ": ",
  #           formatC(
  #             Percentagem,
  #             format = "f",
  #             digits = 1,
  #             decimal.mark = ","
  #           ),
  #           "%"
  #         )
  #       ) %>%
  #       ungroup()
  #     
  #     req(nrow(df_resumo) > 0)
  #     
  #     # ----------------------------------------------------------
  #     # 2. ORDENAR ACTIVIDADES
  #     # ----------------------------------------------------------
  #     
  #     ordem <- df_resumo %>%
  #       group_by(Actividade) %>%
  #       summarise(
  #         Total_Geral = sum(Total),
  #         .groups = "drop"
  #       ) %>%
  #       arrange(Total_Geral) %>%
  #       pull(Actividade)
  #     
  #     df_resumo <- df_resumo %>%
  #       mutate(
  #         Actividade = factor(
  #           Actividade,
  #           levels = ordem
  #         ),
  #         
  #         Tipo_Avaliacao = factor(
  #           Tipo_Avaliacao,
  #           levels = c("Baseline", "Endline")
  #         )
  #       )
  #     
  #     # ----------------------------------------------------------
  #     # 3. ALTURA DINÂMICA
  #     # ----------------------------------------------------------
  #     
  #     n_actividades <- length(ordem)
  #     
  #     altura_grafico <- max(
  #       420,
  #       n_actividades * 65 + 150
  #     )
  #     
  #     # ----------------------------------------------------------
  #     # 4. CONSTRUIR GRÁFICO
  #     # ----------------------------------------------------------
  #     
  #     p <- ggplot(
  #       df_resumo,
  #       aes(
  #         x = Percentagem,
  #         y = Actividade,
  #         fill = Tipo_Avaliacao,
  #         text = tooltip
  #       )
  #     ) +
  #       
  #       geom_col(
  #         position = position_dodge(width = 0.75),
  #         width = 0.62
  #       ) +
  #       
  #       geom_text(
  #         aes(label = label),
  #         position = position_dodge(width = 0.75),
  #         hjust = -0.08,
  #         size = 2.7,
  #         colour = "#333333"
  #       ) +
  #       
  #       scale_fill_manual(
  #         values = c(
  #           "Baseline" = "#8054A2",
  #           "Endline" = "#F77333"
  #         ),
  #         breaks = c("Baseline", "Endline"),
  #         labels = c(
  #           tr("Baseline"),
  #           tr("Endline")
  #         )
  #       ) +
  #       
  #       scale_x_continuous(
  #         breaks = seq(0, 100, 20),
  #         labels = function(x) paste0(x, "%"),
  #         expand = expansion(mult = c(0, 0.02))
  #       ) +
  #       
  #       coord_cartesian(
  #         xlim = c(0, 125),
  #         clip = "off"
  #       ) +
  #       
  #       labs(
  #         title = "",
  #         x = tr("Percentagem de participantes (%)"),
  #         y = "",
  #         fill = tr("Tipo de Avaliação")
  #       ) +
  #       
  #       theme_minimal() +
  #       
  #       theme(
  #         plot.background = element_rect(
  #           fill = "#f5f3f4",
  #           colour = NA
  #         ),
  #         
  #         panel.background = element_rect(
  #           fill = "#f5f3f4",
  #           colour = NA
  #         ),
  #         
  #         panel.grid.major.y = element_blank(),
  #         panel.grid.minor = element_blank(),
  #         
  #         panel.grid.major.x = element_line(
  #           colour = "#DDDDDD",
  #           linewidth = 0.3
  #         ),
  #         
  #         axis.text.y = element_text(
  #           size = 8.5,
  #           colour = "#333333"
  #         ),
  #         
  #         axis.text.x = element_text(
  #           size = 8,
  #           colour = "#555555"
  #         ),
  #         
  #         axis.title.x = element_text(
  #           size = 9,
  #           colour = "#555555",
  #           margin = margin(t = 10)
  #         ),
  #         
  #         legend.position = "bottom",
  #         
  #         legend.title = element_text(size = 9),
  #         legend.text = element_text(size = 8),
  #         legend.key.size = unit(0.35, "cm"),
  #         
  #         plot.margin = margin(
  #           t = 10,
  #           r = 65,
  #           b = 10,
  #           l = 10
  #         )
  #       )
  #     
  #     # ----------------------------------------------------------
  #     # 5. CONVERTER PARA PLOTLY
  #     # ----------------------------------------------------------
  #     
  #     ggplotly(
  #       p,
  #       tooltip = "text",
  #       height = altura_grafico
  #     ) %>%
  #       layout(
  #         paper_bgcolor = "#f5f3f4",
  #         plot_bgcolor = "#f5f3f4",
  #         
  #         margin = list(
  #           l = 10,
  #           r = 65,
  #           t = 20,
  #           b = 75
  #         ),
  #         
  #         legend = list(
  #           orientation = "h",
  #           x = 0.5,
  #           xanchor = "center",
  #           y = -0.22,
  #           font = list(size = 10)
  #         ),
  #         
  #         xaxis = list(
  #           automargin = TRUE
  #         ),
  #         
  #         yaxis = list(
  #           automargin = TRUE
  #         )
  #       ) %>%
  #       config(
  #         displayModeBar = FALSE,
  #         responsive = TRUE
  #       )
  #     
  #   })
  #   
    # 
    # # ============================================================
    # # FUNÇÃO — ENCURTAR ACTIVIDADE PRINCIPAL FORA DO MAR
    # # ============================================================
    # 
    # encurtar_actividade_fora_mar <- function(x) {
    #   
    #   x_lower <- stringr::str_to_lower(
    #     stringr::str_squish(as.character(x))
    #   )
    #   
    #   dplyr::case_when(
    #     is.na(x) | x == "" ~ NA_character_,
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "barraca|negócio no mercado|negocio no mercado|venda ambulante"
    #     ) ~ "Comércio informal",
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "galinhas|patos|cabritos|gado|criação de animais|criacao de animais"
    #     ) ~ "Criação de animais",
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "emprego com contrato"
    #     ) ~ "Emprego formal",
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "estudante"
    #     ) ~ "Estudante",
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "sem trabalho|à procura de trabalho|a procura de trabalho"
    #     ) ~ "Sem trabalho",
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "serviços|servicos|cabeleireira|costureira|cozinheira|restauração|restauracao|moagem|transporte|pedreiro|serralheiro"
    #     ) ~ "Prestação de serviços",
    #     
    #     stringr::str_detect(
    #       x_lower,
    #       "machamba|agricultura|milho|mandioca|hortícolas|horticolas|coqueiros"
    #     ) ~ "Agricultura",
    #     
    #     stringr::str_detect(x_lower, "outra") ~
    #       "Outra actividade",
    #     
    #     TRUE ~ stringr::str_squish(as.character(x))
    #   )
    # }
    # 
    # 
    # # ============================================================
    # # GRÁFICO — ACTIVIDADE PRINCIPAL FORA DO MAR
    # # ============================================================
    # 
    # output$grafico_actividade_fora_mar_detalhe <- renderPlotly({
    #   
    #   df <- dados()
    #   
    #   req(nrow(df) > 0)
    #   
    #   # ----------------------------------------------------------
    #   # 1. PREPARAR DADOS
    #   # ----------------------------------------------------------
    #   
    #   df_resumo <- df %>%
    #     filter(
    #       !is.na(Actividade_Fora_Mar),
    #       Actividade_Fora_Mar != ""
    #     ) %>%
    #     mutate(
    #       Actividade = encurtar_actividade_fora_mar(
    #         Actividade_Fora_Mar
    #       )
    #     ) %>%
    #     filter(
    #       !is.na(Actividade),
    #       Actividade != ""
    #     ) %>%
    #     count(
    #       Actividade,
    #       name = "Total"
    #     ) %>%
    #     mutate(
    #       Percentagem = Total / sum(Total) * 100,
    #       
    #       label = paste0(
    #         Total,
    #         " (",
    #         formatC(
    #           Percentagem,
    #           format = "f",
    #           digits = 1,
    #           decimal.mark = ","
    #         ),
    #         "%)"
    #       ),
    #       
    #       tooltip = paste0(
    #         tr("Actividade"), ": ",
    #         tr(Actividade),
    #         "<br>",
    #         tr("Número de participantes"), ": ",
    #         Total,
    #         "<br>",
    #         tr("Percentagem"), ": ",
    #         formatC(
    #           Percentagem,
    #           format = "f",
    #           digits = 1,
    #           decimal.mark = ","
    #         ),
    #         "%"
    #       )
    #     ) %>%
    #     arrange(Total)
    #   
    #   req(nrow(df_resumo) > 0)
    #   
    #   # ----------------------------------------------------------
    #   # 2. ORDENAR CATEGORIAS
    #   # ----------------------------------------------------------
    #   
    #   df_resumo <- df_resumo %>%
    #     mutate(
    #       Actividade = factor(
    #         Actividade,
    #         levels = Actividade
    #       )
    #     )
    #   
    #   # ----------------------------------------------------------
    #   # 3. ALTURA DINÂMICA
    #   # ----------------------------------------------------------
    #   
    #   n_actividades <- nrow(df_resumo)
    #   
    #   altura_grafico <- max(
    #     380,
    #     n_actividades * 55 + 100
    #   )
    #   
    #   # ----------------------------------------------------------
    #   # 4. CONSTRUIR GRÁFICO
    #   # ----------------------------------------------------------
    #   
    #   p <- ggplot(
    #     df_resumo,
    #     aes(
    #       x = Total,
    #       y = Actividade,
    #       text = tooltip
    #     )
    #   ) +
    #     
    #     geom_col(
    #       fill = "#69C7BE",
    #       width = 0.7
    #     ) +
    #     
    #     geom_text(
    #       aes(label = label),
    #       hjust = -0.1,
    #       size = 3.2,
    #       colour = "#333333"
    #     ) +
    #     
    #     scale_y_discrete(
    #       labels = function(x) {
    #         vapply(x, tr, character(1))
    #       }
    #     ) +
    #     
    #     scale_x_continuous(
    #       expand = expansion(
    #         mult = c(0, 0.18)
    #       )
    #     ) +
    #     
    #     labs(
    #       title = "",
    #       x = tr("Número de participantes"),
    #       y = ""
    #     ) +
    #     
    #     theme_minimal() +
    #     
    #     theme(
    #       plot.background = element_rect(
    #         fill = "#f5f3f4",
    #         colour = NA
    #       ),
    #       
    #       panel.background = element_rect(
    #         fill = "#f5f3f4",
    #         colour = NA
    #       ),
    #       
    #       panel.grid.major.y = element_blank(),
    #       panel.grid.minor = element_blank(),
    #       
    #       panel.grid.major.x = element_line(
    #         colour = "#DDDDDD",
    #         linewidth = 0.3
    #       ),
    #       
    #       axis.text.y = element_text(
    #         size = 8.5,
    #         colour = "#333333"
    #       ),
    #       
    #       axis.text.x = element_text(
    #         size = 8,
    #         colour = "#555555"
    #       ),
    #       
    #       axis.title.x = element_text(
    #         size = 9,
    #         colour = "#555555",
    #         margin = margin(t = 10)
    #       ),
    #       
    #       plot.margin = margin(
    #         t = 10,
    #         r = 45,
    #         b = 10,
    #         l = 10
    #       )
    #     )
    #   
    #   # ----------------------------------------------------------
    #   # 5. CONVERTER PARA PLOTLY
    #   # ----------------------------------------------------------
    #   
    #   ggplotly(
    #     p,
    #     tooltip = "text",
    #     height = altura_grafico
    #   ) %>%
    #     layout(
    #       paper_bgcolor = "#f5f3f4",
    #       plot_bgcolor = "#f5f3f4",
    #       
    #       margin = list(
    #         l = 10,
    #         r = 45,
    #         t = 20,
    #         b = 55
    #       ),
    #       
    #       xaxis = list(
    #         automargin = TRUE
    #       ),
    #       
    #       yaxis = list(
    #         automargin = TRUE
    #       )
    #     ) %>%
    #     config(
    #       displayModeBar = FALSE,
    #       responsive = TRUE
    #     )
    #   
    # })
    # 
    # 
    # # ============================================================
    # # LEITURA — ACTIVIDADE SECUNDÁRIA LIGADA AO MAR
    # # BASELINE E ENDLINE
    # # ============================================================
    # 
    # output$leitura_actividade_secundaria_mar <- renderUI({
    #   
    #   df <- dados()
    #   
    #   req(nrow(df) > 0)
    #   
    #   resumo <- df %>%
    #     filter(
    #       !is.na(Outra_Act_Fora_Mar),
    #       Outra_Act_Fora_Mar != "",
    #       !is.na(Tipo_Avaliacao),
    #       Tipo_Avaliacao != ""
    #     ) %>%
    #     mutate(
    #       Tipo_Avaliacao = case_when(
    #         str_to_lower(Tipo_Avaliacao) == "baseline" ~ "Baseline",
    #         str_to_lower(Tipo_Avaliacao) == "endline" ~ "Endline",
    #         TRUE ~ NA_character_
    #       ),
    #       
    #       Actividade = encurtar_actividade_secundaria_mar(
    #         Outra_Act_Fora_Mar
    #       )
    #     ) %>%
    #     filter(
    #       !is.na(Tipo_Avaliacao),
    #       !is.na(Actividade),
    #       Actividade != ""
    #     ) %>%
    #     count(
    #       Tipo_Avaliacao,
    #       Actividade,
    #       name = "Total"
    #     ) %>%
    #     group_by(Tipo_Avaliacao) %>%
    #     mutate(
    #       Percentagem = Total / sum(Total) * 100
    #     ) %>%
    #     ungroup()
    #   
    #   req(nrow(resumo) > 0)
    #   
    #   formatar_percentagem <- function(x) {
    #     paste0(
    #       formatC(
    #         x,
    #         format = "f",
    #         digits = 1,
    #         decimal.mark = ","
    #       ),
    #       "%"
    #     )
    #   }
    #   
    #   gerar_leitura <- function(tipo) {
    #     
    #     dados_tipo <- resumo %>%
    #       filter(Tipo_Avaliacao == tipo) %>%
    #       arrange(desc(Total))
    #     
    #     if (nrow(dados_tipo) == 0) {
    #       return(
    #         paste0(
    #           "<b>", tr(tipo), ":</b> ",
    #           tr("Sem dados disponíveis"),
    #           "."
    #         )
    #       )
    #     }
    #     
    #     maior <- dados_tipo %>%
    #       slice(1)
    #     
    #     textos <- dados_tipo %>%
    #       mutate(
    #         texto = paste0(
    #           "<b>",
    #           tr(Actividade),
    #           "</b>: ",
    #           Total,
    #           " ",
    #           tr("participante(s)"),
    #           " (",
    #           formatar_percentagem(Percentagem),
    #           ")"
    #         )
    #       ) %>%
    #       pull(texto)
    #     
    #     paste0(
    #       "<b>", tr(tipo), ":</b> ",
    #       tr("A actividade mais frequente é"),
    #       " <b>", tr(maior$Actividade), "</b>, ",
    #       tr("com"), " ",
    #       maior$Total, " ",
    #       tr("participante(s)"),
    #       " (", formatar_percentagem(maior$Percentagem), "). ",
    #       tr("A distribuição das actividades é:"), " ",
    #       paste(textos, collapse = "; "),
    #       "."
    #     )
    #   }
    #   
    #   leitura_baseline <- gerar_leitura("Baseline")
    #   leitura_endline <- gerar_leitura("Endline")
    #   
    #   div(
    #     class = "box-leitura",
    #     HTML(
    #       paste0(
    #         "<b>",
    #         tr("Além da sua actividade principal, tem alguma actividade secundária ligada ao mar?:"),
    #         "</b><br><br>",
    #         leitura_baseline,
    #         "<br><br>",
    #         leitura_endline
    #       )
    #     )
    #   )
    #   
    # })
    # # ============================================================
    # # LEITURA — ACTIVIDADE PRINCIPAL FORA DO MAR
    # # ============================================================
    # 
    # output$leitura_actividade_fora_mar_detalhe <- renderUI({
    #   
    #   df <- dados()
    #   
    #   req(nrow(df) > 0)
    #   
    #   resumo <- df %>%
    #     filter(
    #       !is.na(Actividade_Fora_Mar),
    #       Actividade_Fora_Mar != ""
    #     ) %>%
    #     mutate(
    #       Actividade = encurtar_actividade_fora_mar(
    #         Actividade_Fora_Mar
    #       )
    #     ) %>%
    #     filter(
    #       !is.na(Actividade),
    #       Actividade != ""
    #     ) %>%
    #     count(
    #       Actividade,
    #       name = "Total"
    #     ) %>%
    #     mutate(
    #       Percentagem = Total / sum(Total) * 100
    #     ) %>%
    #     arrange(desc(Total))
    #   
    #   req(nrow(resumo) > 0)
    #   
    #   maior <- resumo %>%
    #     slice(1)
    #   
    #   textos <- resumo %>%
    #     mutate(
    #       texto = paste0(
    #         "<b>",
    #         tr(Actividade),
    #         "</b>: ",
    #         Total,
    #         " ",
    #         tr("participante(s)"),
    #         " (",
    #         formatC(
    #           Percentagem,
    #           format = "f",
    #           digits = 1,
    #           decimal.mark = ","
    #         ),
    #         "%)"
    #       )
    #     ) %>%
    #     pull(texto)
    #   
    #   div(
    #     class = "box-leitura",
    #     HTML(
    #       paste0(
    #         "<b>",
    #         tr("Qual é a sua principal actividade fora do mar?:"),
    #         "</b><br><br>",
    #         
    #         tr("A actividade mais frequente é"),
    #         " <b>",
    #         tr(maior$Actividade),
    #         "</b>, ",
    #         tr("com"),
    #         " ",
    #         maior$Total,
    #         " ",
    #         tr("participante(s)"),
    #         " (",
    #         formatC(
    #           maior$Percentagem,
    #           format = "f",
    #           digits = 1,
    #           decimal.mark = ","
    #         ),
    #         "%). ",
    #         
    #         tr("A distribuição das actividades é:"),
    #         " ",
    #         paste(textos, collapse = "; "),
    #         "."
    #       )
    #     )
    #   )
    #   
    # })
  ############################## PAGINATOMADA DE DECISAO

   # ============================================================
   # PODER DE DECIDIR SOBRE A ACTIVIDADE ECONÓMICA
   # ============================================================
   
   output$grafico_poder_decidir_economica <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     df_resumo <- df %>%
       filter(
         !is.na(Eu_Tenho_Poder_Decidir_Sobre_Actividade_Economica),
         Eu_Tenho_Poder_Decidir_Sobre_Actividade_Economica != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_Tenho_Poder_Decidir_Sobre_Actividade_Economica
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       
       # --------------------------------------------------------
     # APENAS PERCENTAGEM DENTRO DAS BARRAS
     # --------------------------------------------------------
     
     geom_text(
       aes(label = label),
       position = position_stack(
         vjust = 0.5
       ),
       size = 3.5
     ) +
       
       
       # --------------------------------------------------------
     # EIXO Y = 100%
     # --------------------------------------------------------
     
     scale_y_continuous(
       limits = c(0, 100),
       breaks = seq(0, 100, 20),
       labels = function(x) {
         paste0(x, "%")
       }
     ) +
       
       
       # --------------------------------------------------------
     # CORES
     # --------------------------------------------------------
     
     scale_fill_manual(
       values = c(
         "Concordo totalmente" = "#ffc107",
         "Concordo parcialmente" = "#F77333",
         "Não concordo, nem discordo" = "#BDBDBD",
         "Discordo parcialmente" = "#42A5F5",
         "Discordo totalmente" = "#69C7BE"
       )
     ) +
       
       
       # --------------------------------------------------------
     # TÍTULOS
     # --------------------------------------------------------
     
     labs(
       x = "",
       y = "Percentagem",
       fill = "Resposta"
     ) +
       
       
       # --------------------------------------------------------
     # TEMA
     # --------------------------------------------------------
     
     theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(
           size = 10
         ),
         
         axis.text.y = element_text(
           size = 9
         ),
         
         legend.title = element_text(
           face = "bold"
         ),
         # Legenda por baixo
         legend.position = "bottom"
       )
       
     
     
     # ----------------------------------------------------------
     # CONVERTER PARA PLOTLY
     # ----------------------------------------------------------
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   # ============================================================
   # LEITURA POR TIPO DE AVALIAÇÃO
   # ============================================================
   
   output$leitura_poder_decidir <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(Eu_Tenho_Poder_Decidir_Sobre_Actividade_Economica),
         Eu_Tenho_Poder_Decidir_Sobre_Actividade_Economica != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_Tenho_Poder_Decidir_Sobre_Actividade_Economica
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho poder de decidir sobre as minhas actividades económicas (se trabalho, onde, que tipo de trabalho):</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # PODER SOBRE EDUCAÇÃO
   # ============================================================
   
   output$grafico_poder_educacao <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Eu_Tenho_Poder_Sobre_Educacao),
         Eu_Tenho_Poder_Sobre_Educacao != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_Tenho_Poder_Sobre_Educacao
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # ----------------------------------------------------------
     # ORDEM DA BARRA
     # De baixo para cima
     # ----------------------------------------------------------
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       # Apenas percentagens dentro das barras
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       # Eixo Y em 100%
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) {
           paste0(x, "%")
         }
       ) +
       
       # Cores
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(
           size = 10
         ),
         
         axis.text.y = element_text(
           size = 9
         ),
         
         legend.title = element_text(
           face = "bold"
         ),
         
         # Legenda por baixo
         legend.position = "bottom",
         legend.direction = "horizontal",
         legend.justification = "center"
       )
     
     
     # ----------------------------------------------------------
     # PLOTLY
     # ----------------------------------------------------------
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   # ============================================================
   # LEITURA - PODER SOBRE EDUCAÇÃO
   # ============================================================
   
   output$leitura_poder_educacao <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Eu_Tenho_Poder_Sobre_Educacao),
         Eu_Tenho_Poder_Sobre_Educacao != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_Tenho_Poder_Sobre_Educacao
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     req(nrow(resumo) > 0)
     
     
     # Ordem da leitura
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # Criar texto por Tipo_Avaliacao
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho poder de decidir sobre a minha educação/escolaridade.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
  
   # ============================================================
   # GRÁFICO - QUEM DECIDE SOBRE O FUTURO PROFISSIONAL
   # ============================================================
   
   output$grafico_decide_futuro_profissional <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Futuro_Profissional),
         Quem_Decide_Sobre_Futuro_Profissional != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Futuro_Profissional
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # ----------------------------------------------------------
     # ORDEM DA BARRA
     # De baixo para cima
     # ----------------------------------------------------------
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) {
           paste0(x, "%")
         }
       ) +
       
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(
           size = 10
         ),
         
         axis.text.y = element_text(
           size = 9
         ),
         
         legend.title = element_text(
           face = "bold"
         ),
         
         legend.position = "bottom",
         legend.direction = "horizontal",
         legend.justification = "center"
       )
     
     
     # ----------------------------------------------------------
     # PLOTLY
     # ----------------------------------------------------------
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA - QUEM DECIDE SOBRE O FUTURO PROFISSIONAL
   # ============================================================
   
   output$leitura_decide_futuro_profissional <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Futuro_Profissional),
         Quem_Decide_Sobre_Futuro_Profissional != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Futuro_Profissional
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     req(nrow(resumo) > 0)
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho poder de decidir sobre as escolhas ligadas ao meu futuro profissional (aspirações, percurso):</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - QUEM DECIDE SOBRE OS MOVIMENTOS
   # ============================================================
   
   output$grafico_decide_movimentos <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Movimentos),
         Quem_Decide_Sobre_Movimentos != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Movimentos
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # ----------------------------------------------------------
     # ORDEM DA BARRA
     # ----------------------------------------------------------
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) {
           paste0(x, "%")
         }
       ) +
       
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(
           size = 10
         ),
         
         axis.text.y = element_text(
           size = 9
         ),
         
         legend.title = element_text(
           face = "bold"
         ),
         
         legend.position = "bottom",
         legend.direction = "horizontal",
         legend.justification = "center"
       )
     
     
     # ----------------------------------------------------------
     # PLOTLY
     # ----------------------------------------------------------
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA - QUEM DECIDE SOBRE OS MOVIMENTOS
   # ============================================================
   
   output$leitura_decide_movimentos <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Movimentos),
         Quem_Decide_Sobre_Movimentos != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Movimentos
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     req(nrow(resumo) > 0)
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho poder de decidir sobre os meus movimentos (onde vou, quando, com quem, por quanto tempo).:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - QUEM DECIDE SOBRE GRANDES DESPESAS FAMILIARES
   # ============================================================
   
   output$grafico_decide_grandes_despesas <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Grandes_Despesas_familiares),
         Quem_Decide_Sobre_Grandes_Despesas_familiares != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Grandes_Despesas_familiares
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # ----------------------------------------------------------
     # ORDEM DA BARRA
     # ----------------------------------------------------------
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) {
           paste0(x, "%")
         }
       ) +
       
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(size = 10),
         axis.text.y = element_text(size = 9),
         
         legend.title = element_text(face = "bold"),
         legend.position = "bottom",
         legend.direction = "horizontal",
         legend.justification = "center"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA - GRANDES DESPESAS FAMILIARES
   # ============================================================
   
   output$leitura_decide_grandes_despesas <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Grandes_Despesas_familiares),
         Quem_Decide_Sobre_Grandes_Despesas_familiares != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Grandes_Despesas_familiares
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     req(nrow(resumo) > 0)
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho poder de decidir sobre as GRANDES despesas do agregado familiar (ex.:comprar terra, casa, geleira, TV).:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
 
   # ============================================================
   # GRÁFICO - QUEM DECIDE SOBRE PEQUENAS DESPESAS FAMILIARES
   # ============================================================
   
   output$grafico_decide_pequenas_despesas <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Pequenas_Despesas_familiares),
         Quem_Decide_Sobre_Pequenas_Despesas_familiares != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Pequenas_Despesas_familiares
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # ----------------------------------------------------------
     # ORDEM DA BARRA
     # ----------------------------------------------------------
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) {
           paste0(x, "%")
         }
       ) +
       
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(size = 10),
         axis.text.y = element_text(size = 9),
         
         legend.title = element_text(face = "bold"),
         legend.position = "bottom",
         legend.direction = "horizontal",
         legend.justification = "center"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA - PEQUENAS DESPESAS FAMILIARES
   # ============================================================
   
   output$leitura_decide_pequenas_despesas <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Quem_Decide_Sobre_Pequenas_Despesas_familiares),
         Quem_Decide_Sobre_Pequenas_Despesas_familiares != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quem_Decide_Sobre_Pequenas_Despesas_familiares
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     req(nrow(resumo) > 0)
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho poder de decidir sobre as PEQUENAS despesas do agregado familiar (ex.: comida, bebidas não alcoólicas).:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
  
   output$grafico_quem_decide <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     vars_decisao <- c(
       "Outra pessoa toma decisoes:Só eu",
       "Outra pessoa toma decisoes:Mãe",
       "Outra pessoa toma decisoes:Pai",
       "Outra pessoa toma decisoes:Esposo",
       "Outra pessoa toma decisoes:Namorado",
       "Outra pessoa toma decisoes:Irmã",
       "Outra pessoa toma decisoes:Irmão",
       "Outra pessoa toma decisoes:Tia",
       "Outra pessoa toma decisoes:Tio",
       "Outra pessoa toma decisoes:Avô",
       "Outra pessoa toma decisoes:Avó",
       "Outra pessoa toma decisoes:Outro",
       "Outro especificar"
     )
     
     # Número de participantes que responderam à pergunta
     n_respondentes <- df %>%
       select(all_of(vars_decisao)) %>%
       filter(if_any(everything(), ~ !is.na(.) & . != "")) %>%
       nrow()
     
     req(n_respondentes > 0)
     
     df_resumo <- df %>%
       select(all_of(vars_decisao)) %>%
       pivot_longer(
         cols = everything(),
         names_to = "Categoria",
         values_to = "Valor"
       ) %>%
       filter(!is.na(Valor), Valor != "", Valor == 1) %>%
       mutate(
         Pessoa = case_when(
           Categoria == "Outro especificar" ~ "Outro",
           TRUE ~ str_remove(
             Categoria,
             "Outra pessoa toma decisoes:"
           )
         )
       ) %>%
       count(Pessoa, name = "Total") %>%
       mutate(
         Percentagem = Total / n_respondentes * 100,
         label = paste0(
           Total, " (",
           round(Percentagem, 1),
           "%)"
         ),
         Pessoa = reorder(Pessoa, Total)
       )
     
     req(nrow(df_resumo) > 0)
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Total,
         y = Pessoa,
         text = paste0(
           "Pessoa: ", Pessoa,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         fill = "#69C7BE",
         width = 0.7
       ) +
       geom_text(
         aes(label = label),
         hjust = -0.1,
         size = 3.5
       ) +
       scale_x_continuous(
         expand = expansion(mult = c(0, 0.15))
       ) +
       labs(
         title = "",
         x = "Número de participantes",
         y = ""
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.major.y = element_blank(),
         panel.grid.minor = element_blank(),
         axis.text.y = element_text(size = 10),
         axis.text.x = element_text(size = 9)
       )
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_quem_decide <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     vars_decisao <- c(
       "Outra pessoa toma decisoes:Só eu",
       "Outra pessoa toma decisoes:Mãe",
       "Outra pessoa toma decisoes:Pai",
       "Outra pessoa toma decisoes:Esposo",
       "Outra pessoa toma decisoes:Namorado",
       "Outra pessoa toma decisoes:Irmã",
       "Outra pessoa toma decisoes:Irmão",
       "Outra pessoa toma decisoes:Tia",
       "Outra pessoa toma decisoes:Tio",
       "Outra pessoa toma decisoes:Avô",
       "Outra pessoa toma decisoes:Avó",
       "Outra pessoa toma decisoes:Outro",
       "Outro especificar"
     )
     
     n_respondentes <- df %>%
       select(all_of(vars_decisao)) %>%
       filter(if_any(everything(), ~ !is.na(.) & . != "")) %>%
       nrow()
     
     req(n_respondentes > 0)
     
     resumo <- df %>%
       select(all_of(vars_decisao)) %>%
       pivot_longer(
         cols = everything(),
         names_to = "Categoria",
         values_to = "Valor"
       ) %>%
       filter(!is.na(Valor), Valor != "", Valor == 1) %>%
       mutate(
         Pessoa = case_when(
           Categoria == "Outro especificar" ~ "Outro",
           TRUE ~ str_remove(
             Categoria,
             "Outra pessoa toma decisoes:"
           )
         )
       ) %>%
       count(Pessoa, name = "Total") %>%
       mutate(
         Percentagem = Total / n_respondentes * 100
       ) %>%
       arrange(desc(Total))
     
     req(nrow(resumo) > 0)
     
     maior <- resumo %>% slice(1)
     
     textos <- resumo %>%
       mutate(
         texto = paste0(
           "<b>", Pessoa, "</b>: ",
           Total, " participante(s) (",
           round(Percentagem, 1), "%)"
         )
       ) %>%
       pull(texto)
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Por quem ou com quem as decisões são tomadas?:</b> ",
           "A opção mais frequentemente indicada é ",
           "<b>", maior$Pessoa, "</b>, selecionada por ",
           maior$Total, " participante(s) (",
           round(maior$Percentagem, 1), "%). ",
           "No total, responderam à pergunta ",
           "<b>", n_respondentes, " participante(s)</b>. ",
           "A distribuição das opções selecionadas é: ",
           paste(textos, collapse = "; "),
           "."
         )
       )
     )
   })
   
   

  # ========================================================
  #                               NORMAS Sociais
  # ========================================================
   
   
   # ============================================================
   # GRÁFICO - DESEJO DE SER ESCOLHIDO PARA LIDERANÇA
   # ============================================================
   output$grafico_respeito_jovem <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Respeito_Pelo_Jovem_Bairro),
         Respeito_Pelo_Jovem_Bairro != ""
       ) %>%
       count(Respeito_Pelo_Jovem_Bairro, name = "Total") %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           Total,
           " (",
           round(Percentagem, 1),
           "%)"
         )
       ) %>%
       arrange(Total) %>%
       mutate(
         Respeito_Pelo_Jovem_Bairro = factor(
           Respeito_Pelo_Jovem_Bairro,
           levels = Respeito_Pelo_Jovem_Bairro
         )
       )
     
     p <- ggplot(
       resumo,
       aes(
         x = Total,
         y = Respeito_Pelo_Jovem_Bairro,
         text = paste0(
           "Resposta: ",
           Respeito_Pelo_Jovem_Bairro,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       geom_col(
         fill = "#69C7BE",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         hjust = -0.1,
         fontface = "bold",
         size = 4
       ) +
       scale_x_continuous(
         expand = expansion(mult = c(0, 0.15))
       ) +
       labs(
         x = "Número de participantes",
         y = "",
         title = ""
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.major.y = element_blank(),
         panel.grid.minor = element_blank(),
         axis.text.y = element_text(size = 11),
         axis.text.x = element_text(size = 9)
       )
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_respeito_jovem <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Respeito_Pelo_Jovem_Bairro),
         Respeito_Pelo_Jovem_Bairro != ""
       ) %>%
       count(
         Respeito_Pelo_Jovem_Bairro,
         name = "Total"
       ) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       arrange(desc(Total))
     
     req(nrow(resumo) > 0)
     
     maior <- resumo %>%
       slice(1)
     
     textos <- resumo %>%
       mutate(
         texto = paste0(
           "<b>",
           Respeito_Pelo_Jovem_Bairro,
           "</b>: ",
           Total,
           " participante(s) (",
           round(Percentagem, 1),
           "%)"
         )
       ) %>%
       pull(texto)
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Como jovem, você se sente respeitada pelos outros membros da comunidade? (idosos, lideres...):</b> ",
           "A resposta mais frequente foi ",
           "<b>",
           maior$Respeito_Pelo_Jovem_Bairro,
           "</b>, indicada por ",
           maior$Total,
           " participante(s) (",
           round(maior$Percentagem, 1),
           "%). ",
           "A distribuição das respostas foi: ",
           paste(textos, collapse = "; "),
           "."
         )
       )
     )
   })
   
   output$grafico_deseja_lideranca <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Gostaria_Escolhido_Lider_Duma_Organizacao),
         Gostaria_Escolhido_Lider_Duma_Organizacao != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         # ------------------------------------------------------
         # ENCURTAR A RESPOSTA
         # ------------------------------------------------------
         Resposta = case_when(
           
           str_detect(
             str_to_lower(
               Gostaria_Escolhido_Lider_Duma_Organizacao
             ),
             "já ocupo uma posição de líder"
           ) ~ "Já sou líder",
           
           TRUE ~ str_squish(
             Gostaria_Escolhido_Lider_Duma_Organizacao
           )
         )
       ) %>%
       
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       
       group_by(Tipo_Avaliacao) %>%
       
       mutate(
         Percentagem = Total / sum(Total) * 100,
         
         # Apenas percentagem dentro da barra
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       
       ungroup()
     
     
     # ==========================================================
     # ORDEM DAS RESPOSTAS
     # ==========================================================
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Já sou líder",
         "Sim",
         "Provavelmente sim",
         "Provavelmente não",
         "Não"
       )
     )
     
     
     # ==========================================================
     # GRÁFICO
     # ==========================================================
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         
         # ------------------------------------------------------
         # TOOLTIP
         # ------------------------------------------------------
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       # --------------------------------------------------------
     # BARRA 100%
     # --------------------------------------------------------
     
     geom_col(
       position = "stack",
       width = 0.65
     ) +
       
       # --------------------------------------------------------
     # PERCENTAGENS DENTRO DAS BARRAS
     # --------------------------------------------------------
     
     geom_text(
       aes(
         label = label
       ),
       position = position_stack(
         vjust = 0.5
       ),
       size = 3.5
     ) +
       
       # --------------------------------------------------------
     # EIXO Y
     # --------------------------------------------------------
     
     scale_y_continuous(
       limits = c(0, 100),
       breaks = seq(0, 100, 20),
       labels = function(x) {
         paste0(x, "%")
       }
     ) +
       
       # --------------------------------------------------------
     # CORES
     # --------------------------------------------------------
     
     scale_fill_manual(
       values = c(
         "Sim" = "#ffc107",
         "Provavelmente sim" = "#F77333",
         "Já sou líder" = "#9442d4",
         "Provavelmente não" = "#42A5F5",
         "Não" = "#69C7BE"
       )
     ) +
       
       # --------------------------------------------------------
     # TÍTULOS
     # --------------------------------------------------------
     
     labs(
       x = "",
       y = "Percentagem",
       fill = "Resposta"
     ) +
       
       # --------------------------------------------------------
     # TEMA
     # --------------------------------------------------------
     
     theme_minimal() +
       
       theme(
         
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         
         panel.grid.minor = element_blank(),
         
         axis.text.x = element_text(
           size = 10
         ),
         
         axis.text.y = element_text(
           size = 9
         ),
         
         legend.title = element_text(
           face = "bold"
         ),
         
         # Legenda por baixo
         legend.position = "bottom",
         
         legend.direction = "horizontal",
         
         legend.justification = "center"
       )
     
     
     # ==========================================================
     # PLOTLY
     # ==========================================================
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA - DESEJO DE SER ESCOLHIDO PARA LIDERANÇA
   # ============================================================
   
   output$leitura_deseja_lideranca <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ==========================================================
     # PREPARAR DADOS
     # ==========================================================
     
     resumo <- df %>%
       filter(
         !is.na(Gostaria_Escolhido_Lider_Duma_Organizacao),
         Gostaria_Escolhido_Lider_Duma_Organizacao != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       
       mutate(
         
         # ------------------------------------------------------
         # ENCURTAR A RESPOSTA
         # ------------------------------------------------------
         
         Resposta = case_when(
           
           str_detect(
             str_to_lower(
               Gostaria_Escolhido_Lider_Duma_Organizacao
             ),
             "já ocupo uma posição de líder"
           ) ~ "Já sou líder",
           
           TRUE ~ str_squish(
             Gostaria_Escolhido_Lider_Duma_Organizacao
           )
         )
       ) %>%
       
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       
       group_by(Tipo_Avaliacao) %>%
       
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ==========================================================
     # ORDEM DA LEITURA
     # ==========================================================
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Já sou líder",
         "Sim",
         "Provavelmente sim",
         "Provavelmente não",
         "Não"
       )
     )
     
     
     # ==========================================================
     # CRIAR TEXTO POR TIPO DE AVALIAÇÃO
     # ==========================================================
     
     leituras <- resumo %>%
       
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       
       group_by(Tipo_Avaliacao) %>%
       
       summarise(
         
         texto = paste0(
           
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         
         .groups = "drop"
       )
     
     
     # ==========================================================
     # APRESENTAR LEITURA
     # ==========================================================
     
     div(
       
       class = "box-leitura",
       
       HTML(
         paste0(
           
           "<b>Gostaria de alguma vez ser escolhido para ser líder duma organização (professional/negócio, escola, político, organização comunitária, etc.)?:</b> ",
           
           paste(
             leituras$texto,
             collapse = ". "
           ),
           
           "."
         )
       )
     )
   })
   
   output$grafico_mulheres_lideranca <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Mulheres_Selecionadas_Para_Posicao_Lideranca),
         Mulheres_Selecionadas_Para_Posicao_Lideranca != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Mulheres_Selecionadas_Para_Posicao_Lideranca
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # ----------------------------------------------------------
     # ORDEM DA BARRA
     # ----------------------------------------------------------
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Frequentemente",
         "Algumas vezes",
         "Raramente",
         "Nunca"
       )
     )
     
     
     # ----------------------------------------------------------
     # GRÁFICO
     # ----------------------------------------------------------
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ",
           Tipo_Avaliacao,
           "<br>Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       
       scale_fill_manual(
         values = c(
           "Frequentemente" = "#ffc107",
           "Algumas vezes" = "#F77333",
           "Raramente" = "#42A5F5",
           "Nunca" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Frequência"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         axis.text.x = element_text(size = 10),
         axis.text.y = element_text(size = 9),
         legend.title = element_text(face = "bold"),
         legend.position = "bottom",
         legend.direction = "horizontal",
         legend.justification = "center"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA - MULHERES SELECIONADAS PARA LIDERANÇA
   # ============================================================
   
   output$leitura_mulheres_lideranca <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Mulheres_Selecionadas_Para_Posicao_Lideranca),
         Mulheres_Selecionadas_Para_Posicao_Lideranca != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Mulheres_Selecionadas_Para_Posicao_Lideranca
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     req(nrow(resumo) > 0)
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Nunca",
         "Raramente",
         "Algumas vezes",
         "Frequentemente"
       )
     )
     
     leituras <- resumo %>%
       arrange(Tipo_Avaliacao, Resposta) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Aqui na sua comunidade com que frequência as mulheres são selecionadas 
           para posições de liderança em organizações (professional/negócio, inclusão de pequenas empresas, escola, 
           político, organização comunitária, etc.)?:</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - APROVARIA UMA MULHER SELECIONADA PARA LIDERAR
   # ============================================================
   
   output$grafico_aprovaria_mulher_liderar <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Aprovaria_Uma_Mulher_Selecionada_Para_Liderar),
         Aprovaria_Uma_Mulher_Selecionada_Para_Liderar != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Aprovaria_Uma_Mulher_Selecionada_Para_Liderar
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()

     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Aprovo totalmente",
         "Aprovo moderadamente",
         "Não aprovo nem desaprovo",
         "Desaprovo moderadamente",
         "Desaprovo totalmente"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Aprovo totalmente" = "#ffc107",
           "Aprovo moderadamente" = "#F77333",
           "Não aprovo nem desaprovo" = "#BDBDBD",
           "Desaprovo moderadamente" = "#42A5F5",
           "Desaprovo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA
   # ============================================================
   
   output$leitura_aprovaria_mulher_liderar <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Aprovaria_Uma_Mulher_Selecionada_Para_Liderar),
         Aprovaria_Uma_Mulher_Selecionada_Para_Liderar != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Aprovaria_Uma_Mulher_Selecionada_Para_Liderar
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Desaprovo totalmente",
         "Desaprovo moderadamente",
         "Não aprovo nem desaprovo",
         "Aprovo moderadamente",
         "Aprovo totalmente"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Aprovaria ou não, que uma mulher aqui na zona fosse selecionada para liderar
uma organização? (professional/negócio, escola, político, organização comunitária, etc.):</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - QUANTAS PESSOAS APROVARIAM UMA MULHER PARA LIDERAR
   # ============================================================
   
   output$grafico_quantas_aprovariam_mulher <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Quantas_Pessoas_Aprovariam_Uma_Mulher_LIder),
         Quantas_Pessoas_Aprovariam_Uma_Mulher_LIder != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quantas_Pessoas_Aprovariam_Uma_Mulher_LIder
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     # Ordem visual:
     # Quase todos
     # Mais que metade
     # Cerca metade
     # Menos de metade
     # Muito poucas ou nenhuma
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Quase todos",
         "Mais que metade",
         "Cerca metade",
         "Menos de metade",
         "Muito poucas ou nenhuma"
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Quase todos" = "#9442d4",
           "Mais que metade" = "#ffc107",
           "Cerca metade" = "#F77333",
           "Menos de metade" = "#42A5F5",
           "Muito poucas ou nenhuma" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA
   # ============================================================
   
   output$leitura_quantas_aprovariam_mulher <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Quantas_Pessoas_Aprovariam_Uma_Mulher_LIder),
         Quantas_Pessoas_Aprovariam_Uma_Mulher_LIder != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Quantas_Pessoas_Aprovariam_Uma_Mulher_LIder
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Quase todos",
         "Mais que metade",
         "Cerca metade",
         "Menos de metade",
         "Muito poucas ou nenhuma"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Na sua opinião, quantas pessoas aqui da zona aprovariam que uma mulher fosse selecionada para liderar uma organização? (professional/negócio, escola, político, organização comunitária, etc.)?:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - UMA MULHER DEVERIA ACEITAR VIOLÊNCIA DOMÉSTICA
   # ============================================================
   
   output$grafico_mulher_aceitar_violencia <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Uma_Mulher_Deveria_Aceitar_Violencia_Domestica),
         Uma_Mulher_Deveria_Aceitar_Violencia_Domestica != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Uma_Mulher_Deveria_Aceitar_Violencia_Domestica
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA
   # ============================================================
   
   output$leitura_mulher_aceitar_violencia <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Uma_Mulher_Deveria_Aceitar_Violencia_Domestica),
         Uma_Mulher_Deveria_Aceitar_Violencia_Domestica != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Uma_Mulher_Deveria_Aceitar_Violencia_Domestica
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Discordo totalmente",
         "Discordo parcialmente",
         "Não concordo, nem discordo",
         "Concordo parcialmente",
         "Concordo totalmente"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Uma mulher deveria aceitar violência doméstica para manter a familia junta.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - VIOLÊNCIA DO HOMEM CONTRA A MULHER
   # ============================================================
   
   output$grafico_homem_bate_mulher <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Se_um_homem_bate_sua_mulher_e_assunto_daquele_casal),
         Se_um_homem_bate_sua_mulher_e_assunto_daquele_casal != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Se_um_homem_bate_sua_mulher_e_assunto_daquele_casal
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA
   # ============================================================
   
   output$leitura_homem_bate_mulher <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Se_um_homem_bate_sua_mulher_e_assunto_daquele_casal),
         Se_um_homem_bate_sua_mulher_e_assunto_daquele_casal != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Se_um_homem_bate_sua_mulher_e_assunto_daquele_casal
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Discordo totalmente",
         "Discordo parcialmente",
         "Não concordo, nem discordo",
         "Concordo parcialmente",
         "Concordo totalmente"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Se um homem bate sua mulher, isto e um assunto daquele casal e nao devem falar sobre o assunto com outras pessoas:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   # ========================================================
   # EFICACIA
   # ========================================================
   
   
   # ============================================================
   # GRÁFICO - PESSOAS PARA FALAR QUANDO SE SENTE SOZINHA
   # ============================================================
   output$grafico_pessoas_falar_sozinha <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Pessoas_para_falar_quando_se_sente_sozinha),
         Pessoas_para_falar_quando_se_sente_sozinha != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "^não"
           ) ~ "Ninguém",
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "um amigo"
           ) ~ "Uma pessoa",
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "algumas pessoas"
           ) ~ "Algumas pessoas",
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "vários amigos|varios amigos"
           ) ~ "Várias pessoas",
           
           TRUE ~ str_squish(
             Pessoas_para_falar_quando_se_sente_sozinha
           )
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Ninguém",
         "Uma pessoa",
         "Algumas pessoas",
         "Várias pessoas"
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 10),
         labels = function(x) paste0(x, "%"),
         expand = expansion(
           mult = c(0, 0.03)
         )
       ) +
       
       scale_fill_manual(
         values = c(
           "Várias pessoas" = "#ffc107",
           "Algumas pessoas" = "#F77333",
           "Uma pessoa" = "#42A5F5",
           "Ninguém" = "#69C7BE"
         )
       ) +
       
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal",
         axis.text.x = element_text(
           size = 10
         ),
         axis.text.y = element_text(
           size = 10
         ),
         axis.title.y = element_text(
           size = 11,
           face = "bold"
         )
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4",
         margin = list(
           t = 20,
           r = 30,
           b = 80,
           l = 60
         )
       )
   })
   
   
   # ============================================================
   # LEITURA
   # ============================================================
   
   output$leitura_pessoas_falar_sozinha <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Pessoas_para_falar_quando_se_sente_sozinha),
         Pessoas_para_falar_quando_se_sente_sozinha != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "^não"
           ) ~ "Ninguém",
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "um amigo"
           ) ~ "Uma pessoa",
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "algumas pessoas"
           ) ~ "Algumas pessoas",
           
           str_detect(
             str_to_lower(
               Pessoas_para_falar_quando_se_sente_sozinha
             ),
             "varios amigos"
           ) ~ "Várias pessoas",
           
           TRUE ~ str_squish(
             Pessoas_para_falar_quando_se_sente_sozinha
           )
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Várias pessoas",
         "Uma pessoa",
         "Algumas pessoas",
         "Ninguém"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Se você se sentisse sozinha, tem algumas pessoas com quem poderia falar?:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ============================================================
   # GRÁFICO - PESSOAS PARA DISCUTIR PROBLEMAS
   # ============================================================
   
   output$grafico_pessoas_discutir_problemas <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Pessoas_para_discutir_problemas),
         Pessoas_para_discutir_problemas != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "^não"
           ) ~ "Ninguém",
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "um amigo"
           ) ~ "Uma pessoa",
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "alguns"
           ) ~ "Algumas pessoas",
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "varios amigos"
           ) ~ "Várias pessoas",
           
           TRUE ~ str_squish(
             Pessoas_para_discutir_problemas
           )
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Várias pessoas",
         "Algumas pessoas",
         "Uma pessoa",
         "Ninguém"
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Várias pessoas" = "#ffc107",
           "Algumas pessoas" = "#F77333",
           "Uma pessoa" = "#42A5F5",
           "Ninguém" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   # ============================================================
   # LEITURA
   # ============================================================
   
   output$leitura_pessoas_discutir_problemas <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Pessoas_para_discutir_problemas),
         Pessoas_para_discutir_problemas != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "^não"
           ) ~ "Ninguém",
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "um amigo"
           ) ~ "Uma pessoa",
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "alguns"
           ) ~ "Algumas pessoas",
           
           str_detect(
             str_to_lower(
               Pessoas_para_discutir_problemas
             ),
             "varios amigos"
           ) ~ "Várias pessoas",
           
           TRUE ~ str_squish(
             Pessoas_para_discutir_problemas
           )
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Ninguém",
         "Uma pessoa",
         "Algumas pessoas",
         "Várias pessoas"
       )
     )
     
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Se você tivesse um problema (por exemplo com seu namorado, marido, sogra, mãe), tem alguma pessoa com quem pode discutir?:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
 ############## Amigos para partilhar alegria e tristeza
   
   
   output$grafico_partilhar_alegrias <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Eu_tenho_amigos_com_quem_posso_compartilhar_alegrias_tristezas),
         Eu_tenho_amigos_com_quem_posso_compartilhar_alegrias_tristezas != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_tenho_amigos_com_quem_posso_compartilhar_alegrias_tristezas
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_partilhar_alegrias <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(Eu_tenho_amigos_com_quem_posso_compartilhar_alegrias_tristezas),
         Eu_tenho_amigos_com_quem_posso_compartilhar_alegrias_tristezas != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_tenho_amigos_com_quem_posso_compartilhar_alegrias_tristezas
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu tenho amigos com quem posso compartilhar as minhas alegrias e tristezas.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   ######################## Amigos para discutir
   
   
   output$grafico_discutir_amigos <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Eu_posso_discutir_meus_problemas_com_meus_amigos),
         Eu_posso_discutir_meus_problemas_com_meus_amigos != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_posso_discutir_meus_problemas_com_meus_amigos
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_discutir_amigos <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(Eu_posso_discutir_meus_problemas_com_meus_amigos),
         Eu_posso_discutir_meus_problemas_com_meus_amigos != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_posso_discutir_meus_problemas_com_meus_amigos
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu posso discutir os meus problemas com os meus amigos.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   ################################## Os meus amigos e familiares dão-me o apoio de que preciso.
   
   output$grafico_familiares_apoiam <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Os_meus_amigos_familiares_dao_me_apoio_que_preciso),
         Os_meus_amigos_familiares_dao_me_apoio_que_preciso != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Os_meus_amigos_familiares_dao_me_apoio_que_preciso
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_familiares_apoiam <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(Os_meus_amigos_familiares_dao_me_apoio_que_preciso),
         Os_meus_amigos_familiares_dao_me_apoio_que_preciso != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Os_meus_amigos_familiares_dao_me_apoio_que_preciso
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Os meus amigos e familiares dão-me oapoio de que preciso.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   ################# A_minha_familia_pode_me_ajudar_tomar_decisoes
   
   output$grafico_familia_apoia_decisao <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(A_minha_familia_pode_me_ajudar_tomar_decisoes),
         A_minha_familia_pode_me_ajudar_tomar_decisoes != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           A_minha_familia_pode_me_ajudar_tomar_decisoes
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_familia_apoia_decisao <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(A_minha_familia_pode_me_ajudar_tomar_decisoes),
         A_minha_familia_pode_me_ajudar_tomar_decisoes != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           A_minha_familia_pode_me_ajudar_tomar_decisoes
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>A minha família pode me ajudar a tomar decisões.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   ######################## AUTO_ESTIMA
   
   output$grafico_pessoa_valor <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Eu_sinto_que_sou_uma_pessoa_valor_quanto_outras_pessoas),
         Eu_sinto_que_sou_uma_pessoa_valor_quanto_outras_pessoas != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_sinto_que_sou_uma_pessoa_valor_quanto_outras_pessoas
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_pessoa_valor <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(Eu_sinto_que_sou_uma_pessoa_valor_quanto_outras_pessoas),
         Eu_sinto_que_sou_uma_pessoa_valor_quanto_outras_pessoas != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_sinto_que_sou_uma_pessoa_valor_quanto_outras_pessoas
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu sinto que sou uma pessoa de valor, no mínimo tanto quanto as outras pessoas.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   #############################  As_vezes_acho_que_nao_presto_para_nada
   
   
   output$grafico_pessoa_nao_presta <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(As_vezes_acho_que_nao_presto_para_nada),
         As_vezes_acho_que_nao_presto_para_nada != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           As_vezes_acho_que_nao_presto_para_nada
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_pessoa_nao_presta <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(As_vezes_acho_que_nao_presto_para_nada),
         As_vezes_acho_que_nao_presto_para_nada != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           As_vezes_acho_que_nao_presto_para_nada
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Às vezes acho que não presto para nada. (INVERSO — alta agência = discordar):</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   # ########################## Levando tudo em conta, eu penso que sou uma pessoa fracassada. (INVERSO — alta agência = discordar)
   # 
   output$grafico_pessoa_fracassada <- renderPlotly({

     df <- dados()

     req(nrow(df) > 0)

     df_resumo <- df %>%
       filter(
         !is.na(Eu_penso_que_sou_uma_pessoa_fracassada),
         Eu_penso_que_sou_uma_pessoa_fracassada != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_penso_que_sou_uma_pessoa_fracassada
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()

     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"



       )
     )


     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )


     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })

   output$leitura_pessoa_fracassada <- renderUI({

     df <- dados()

     req(nrow(df) > 0)


     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------

     resumo <- df %>%
       filter(
         !is.na(Eu_penso_que_sou_uma_pessoa_fracassada),
         Eu_penso_que_sou_uma_pessoa_fracassada != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_penso_que_sou_uma_pessoa_fracassada
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()


     req(nrow(resumo) > 0)


     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------

     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )


     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------

     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",

           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )


     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------

     div(
       class = "box-leitura",

       HTML(
         paste0(
           "<b>Levando tudo em conta, eu penso que sou uma pessoa fracassada. (INVERSO — alta agência = discordar):</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   ################# Boas QUALIDADES
   
   output$grafico_pessoa_boas_qualidades <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Eu_acho_que_tenho_varias_boas_qualidades),
         Eu_acho_que_tenho_varias_boas_qualidades != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_acho_que_tenho_varias_boas_qualidades
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_pessoa_boas_qualidades <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(Eu_acho_que_tenho_varias_boas_qualidades),
         Eu_acho_que_tenho_varias_boas_qualidades != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           Eu_acho_que_tenho_varias_boas_qualidades
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>Eu acho que tenho várias boas qualidades.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   ################################# satisfeita_comigo
   
   output$grafico_satisfeita_comigo <- renderPlotly({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(No_geral_estou_satisfeita_comigo_mesma),
         No_geral_estou_satisfeita_comigo_mesma != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           No_geral_estou_satisfeita_comigo_mesma
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           round(Percentagem, 1),
           "%"
         )
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
         
         
         
       )
     )
     
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(
         position = "stack",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Concordo totalmente" = "#ffc107",
           "Concordo parcialmente" = "#F77333",
           "Não concordo, nem discordo" = "#BDBDBD",
           "Discordo parcialmente" = "#42A5F5",
           "Discordo totalmente" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_satisfeita_comigo <- renderUI({
     
     df <- dados()
     
     req(nrow(df) > 0)
     
     
     # ----------------------------------------------------------
     # Preparar dados
     # ----------------------------------------------------------
     
     resumo <- df %>%
       filter(
         !is.na(No_geral_estou_satisfeita_comigo_mesma),
         No_geral_estou_satisfeita_comigo_mesma != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = str_squish(
           No_geral_estou_satisfeita_comigo_mesma
         )
       ) %>%
       count(
         Tipo_Avaliacao,
         Resposta,
         name = "Total"
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       ungroup()
     
     
     req(nrow(resumo) > 0)
     
     
     # ----------------------------------------------------------
     # ORDEM DA LEITURA
     # ----------------------------------------------------------
     
     resumo$Resposta <- factor(
       resumo$Resposta,
       levels = c(
         "Concordo totalmente",
         "Concordo parcialmente",
         "Não concordo, nem discordo",
         "Discordo parcialmente",
         "Discordo totalmente"
       )
     )
     
     
     # ----------------------------------------------------------
     # Criar texto para cada Tipo_Avaliacao
     # ----------------------------------------------------------
     
     leituras <- resumo %>%
       arrange(
         Tipo_Avaliacao,
         Resposta
       ) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>",
           first(Tipo_Avaliacao),
           "</b>: ",
           
           paste0(
             Resposta,
             " = ",
             Total,
             " (",
             round(Percentagem, 1),
             "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     
     # ----------------------------------------------------------
     # Apresentar leitura
     # ----------------------------------------------------------
     
     div(
       class = "box-leitura",
       
       HTML(
         paste0(
           "<b>No geral, eu estou satisfeita comigo mesma.:</b> ",
           paste(
             leituras$texto,
             collapse = ". "
           ),
           "."
         )
       )
     )
   })
   
   output$grafico_alcancar_objectivos <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(`Alcançar objectivos profissionais`),
         `Alcançar objectivos profissionais` != ""
       ) %>%
       count(
         `Alcançar objectivos profissionais`,
         name = "Total"
       ) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(
           Total,
           " (",
           round(Percentagem, 1),
           "%)"
         )
       ) %>%
       arrange(Total) %>%
       mutate(
         Resposta = factor(
           `Alcançar objectivos profissionais`,
           levels = `Alcançar objectivos profissionais`
         )
       )
     
     p <- ggplot(
       resumo,
       aes(
         x = Total,
         y = Resposta,
         text = paste0(
           "Resposta: ",
           Resposta,
           "<br>N = ",
           Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       geom_col(
         fill = "#69C7BE",
         width = 0.65
       ) +
       geom_text(
         aes(label = label),
         hjust = -0.1,
         fontface = "bold",
         size = 4
       ) +
       scale_x_continuous(
         expand = expansion(mult = c(0, 0.15))
       ) +
       labs(
         x = "Número de participantes",
         y = "",
         title = ""
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.background = element_rect(
           fill = "#f5f3f4",
           colour = NA
         ),
         panel.grid.major.y = element_blank(),
         panel.grid.minor = element_blank(),
         axis.text.y = element_text(size = 11),
         axis.text.x = element_text(size = 9)
       )
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_alcancar_objectivos <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(`Alcançar objectivos profissionais`),
         `Alcançar objectivos profissionais` != ""
       ) %>%
       count(
         `Alcançar objectivos profissionais`,
         name = "Total"
       ) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100
       ) %>%
       arrange(desc(Total))
     
     req(nrow(resumo) > 0)
     
     maior <- resumo %>%
       slice(1)
     
     textos <- resumo %>%
       mutate(
         texto = paste0(
           "<b>",
           `Alcançar objectivos profissionais`,
           "</b>: ",
           Total,
           " participante(s) (",
           round(Percentagem, 1),
           "%)"
         )
       ) %>%
       pull(texto)
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Antes de engressar na formação, você tinha uma perspectiva clara sobre seus objectivos profissionais do futuro?:</b> ",
           "A resposta mais frequente foi ",
           "<b>",
           maior$`Alcançar objectivos profissionais`,
           "</b>, indicada por ",
           maior$Total,
           " participante(s) (",
           round(maior$Percentagem, 1),
           "%). ",
           "A distribuição das respostas foi: ",
           paste(textos, collapse = "; "),
           "."
         )
       )
     )
   })
   
   
   output$grafico_expressar_opiniao <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(`Expressar_minha_opiniao_minha_familia`),
         `Expressar_minha_opiniao_minha_familia` != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(
             str_to_lower(str_squish(`Expressar_minha_opiniao_minha_familia`)),
             "^01|^1"
           ) ~ "Definitivamente não posso fazer",
           str_detect(
             str_to_lower(str_squish(`Expressar_minha_opiniao_minha_familia`)),
             "^02|^2"
           ) ~ "Provavelmente não posso fazer",
           str_detect(
             str_to_lower(str_squish(`Expressar_minha_opiniao_minha_familia`)),
             "^03|^3"
           ) ~ "Talvez possa fazer",
           str_detect(
             str_to_lower(str_squish(`Expressar_minha_opiniao_minha_familia`)),
             "^04|^4"
           ) ~ "Provavelmente posso fazer",
           str_detect(
             str_to_lower(str_squish(`Expressar_minha_opiniao_minha_familia`)),
             "^05|^5"
           ) ~ "Completamente certa que posso fazer",
           TRUE ~ str_squish(`Expressar_minha_opiniao_minha_familia`)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(round(Percentagem, 1), "%")
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Completamente certa que posso fazer",
         "Provavelmente posso fazer",
         "Talvez possa fazer",
         "Provavelmente não posso fazer",
         "Definitivamente não posso fazer"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ", round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(position = "stack", width = 0.65) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Completamente certa que posso fazer" = "#ffc107",
           "Provavelmente posso fazer" = "#F77333",
           "Talvez possa fazer" = "#9442d4",
           "Provavelmente não posso fazer" = "#42A5F5",
           "Definitivamente não posso fazer" = "#69C7BE"
         )
       ) +
       labs(
         x = "",
         y = "Percentagem",
         fill = "Resposta"
       ) +
       theme_minimal() +
       theme(
         plot.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     ggplotly(p, tooltip = "text") %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   output$leitura_expressar_opiniao <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(`Expressar_minha_opiniao_minha_familia`),
         `Expressar_minha_opiniao_minha_familia` != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(`Expressar_minha_opiniao_minha_familia`), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_minha_familia`), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_minha_familia`), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_minha_familia`), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_minha_familia`), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(`Expressar_minha_opiniao_minha_familia`)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(Percentagem = Total / sum(Total) * 100) %>%
       ungroup()
     
     leituras <- resumo %>%
       arrange(Tipo_Avaliacao, Resposta) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>", first(Tipo_Avaliacao), "</b>: ",
           paste0(
             Resposta, " = ", Total, " (",
             round(Percentagem, 1), "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Expressar a minha opinião na minha família:</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   
   output$grafico_expressar_nao_concordando <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`),
         `Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe` != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(round(Percentagem, 1), "%")
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Completamente certa que posso fazer",
         "Provavelmente posso fazer",
         "Talvez possa fazer",
         "Provavelmente não posso fazer",
         "Definitivamente não posso fazer"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ", round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(position = "stack", width = 0.65) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Completamente certa que posso fazer" = "#ffc107",
           "Provavelmente posso fazer" = "#F77333",
           "Talvez possa fazer" = "#9442d4",
           "Provavelmente não posso fazer" = "#42A5F5",
           "Definitivamente não posso fazer" = "#69C7BE"
         )
       ) +
       labs(x = "", y = "Percentagem", fill = "Resposta") +
       theme_minimal() +
       theme(
         plot.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     ggplotly(p, tooltip = "text") %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   output$leitura_expressar_nao_concordando <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`),
         `Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe` != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(`Expressar_minha_opiniao_mesmo_nao_concordo_com_chefe`)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(Percentagem = Total / sum(Total) * 100) %>%
       ungroup()
     
     leituras <- resumo %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>", first(Tipo_Avaliacao), "</b>: ",
           paste0(
             Resposta, " = ", Total, " (",
             round(Percentagem, 1), "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Expressar a minha opinião mesmo quando não concordo com o/a chefe do agregado familiar:</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   output$grafico_expressar_trabalho <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Expressar_minha_opiniao_trabalho),
         Expressar_minha_opiniao_trabalho != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(Expressar_minha_opiniao_trabalho)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(round(Percentagem, 1), "%")
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Completamente certa que posso fazer",
         "Provavelmente posso fazer",
         "Talvez possa fazer",
         "Provavelmente não posso fazer",
         "Definitivamente não posso fazer"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ", round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(position = "stack", width = 0.65) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Completamente certa que posso fazer" = "#ffc107",
           "Provavelmente posso fazer" = "#F77333",
           "Talvez possa fazer" = "#9442d4",
           "Provavelmente não posso fazer" = "#42A5F5",
           "Definitivamente não posso fazer" = "#69C7BE"
         )
       ) +
       labs(x = "", y = "Percentagem", fill = "Resposta") +
       theme_minimal() +
       theme(
         plot.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     ggplotly(p, tooltip = "text") %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   output$leitura_expressar_trabalho <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Expressar_minha_opiniao_trabalho),
         Expressar_minha_opiniao_trabalho != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(Expressar_minha_opiniao_trabalho), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(Expressar_minha_opiniao_trabalho)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(Percentagem = Total / sum(Total) * 100) %>%
       ungroup()
     
     leituras <- resumo %>%
       arrange(Tipo_Avaliacao, Resposta) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>", first(Tipo_Avaliacao), "</b>: ",
           paste0(
             Resposta, " = ", Total, " (",
             round(Percentagem, 1), "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Expressar a minha opinião num âmbito de trabalho/serviço.:</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   output$grafico_expressar_escola <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(`Expressar_minha_opiniao_escola`),
         `Expressar_minha_opiniao_escola` != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(`Expressar_minha_opiniao_escola`)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(round(Percentagem, 1), "%")
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Completamente certa que posso fazer",
         "Provavelmente posso fazer",
         "Talvez possa fazer",
         "Provavelmente não posso fazer",
         "Definitivamente não posso fazer"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ", round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(position = "stack", width = 0.65) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Completamente certa que posso fazer" = "#ffc107",
           "Provavelmente posso fazer" = "#F77333",
           "Talvez possa fazer" = "#9442d4",
           "Provavelmente não posso fazer" = "#42A5F5",
           "Definitivamente não posso fazer" = "#69C7BE"
         )
       ) +
       labs(x = "", y = "Percentagem", fill = "Resposta") +
       theme_minimal() +
       theme(
         plot.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     ggplotly(p, tooltip = "text") %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   output$leitura_expressar_escola <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(`Expressar_minha_opiniao_escola`),
         `Expressar_minha_opiniao_escola` != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(`Expressar_minha_opiniao_escola`), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(`Expressar_minha_opiniao_escola`)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(Percentagem = Total / sum(Total) * 100) %>%
       ungroup()
     
     leituras <- resumo %>%
       arrange(Tipo_Avaliacao, Resposta) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>", first(Tipo_Avaliacao), "</b>: ",
           paste0(
             Resposta, " = ", Total, " (",
             round(Percentagem, 1), "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Expressar a minha opinião se estou em desacordo com o director da escola ou com um colega sénior no trabalho:</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   output$grafico_defender_injusticas <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Defender_me_se_for_tratada_injustamente),
         Defender_me_se_for_tratada_injustamente != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(Defender_me_se_for_tratada_injustamente)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(round(Percentagem, 1), "%")
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Completamente certa que posso fazer",
         "Provavelmente posso fazer",
         "Talvez possa fazer",
         "Provavelmente não posso fazer",
         "Definitivamente não posso fazer"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ", round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(position = "stack", width = 0.65) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Completamente certa que posso fazer" = "#ffc107",
           "Provavelmente posso fazer" = "#F77333",
           "Talvez possa fazer" = "#9442d4",
           "Provavelmente não posso fazer" = "#42A5F5",
           "Definitivamente não posso fazer" = "#69C7BE"
         )
       ) +
       labs(x = "", y = "Percentagem", fill = "Resposta") +
       theme_minimal() +
       theme(
         plot.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     ggplotly(p, tooltip = "text") %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   output$leitura_defender_injusticas <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Defender_me_se_for_tratada_injustamente),
         Defender_me_se_for_tratada_injustamente != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(Defender_me_se_for_tratada_injustamente), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(Defender_me_se_for_tratada_injustamente)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(Percentagem = Total / sum(Total) * 100) %>%
       ungroup()
     
     leituras <- resumo %>%
       arrange(Tipo_Avaliacao, Resposta) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>", first(Tipo_Avaliacao), "</b>: ",
           paste0(
             Resposta, " = ", Total, " (",
             round(Percentagem, 1), "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Defender-me se for tratada/o injustamente (verbalmente):</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   output$grafico_expressar_infeliz <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     df_resumo <- df %>%
       filter(
         !is.na(Dizer_outros_pararem_quando_fazer_me_infeliz),
         Dizer_outros_pararem_quando_fazer_me_infeliz != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(
         Percentagem = Total / sum(Total) * 100,
         label = paste0(round(Percentagem, 1), "%")
       ) %>%
       ungroup()
     
     df_resumo$Resposta <- factor(
       df_resumo$Resposta,
       levels = c(
         "Completamente certa que posso fazer",
         "Provavelmente posso fazer",
         "Talvez possa fazer",
         "Provavelmente não posso fazer",
         "Definitivamente não posso fazer"
       )
     )
     
     p <- ggplot(
       df_resumo,
       aes(
         x = Tipo_Avaliacao,
         y = Percentagem,
         fill = Resposta,
         text = paste0(
           "Tipo de avaliação: ", Tipo_Avaliacao,
           "<br>Resposta: ", Resposta,
           "<br>N = ", Total,
           "<br>Percentagem = ", round(Percentagem, 1), "%"
         )
       )
     ) +
       geom_col(position = "stack", width = 0.65) +
       geom_text(
         aes(label = label),
         position = position_stack(vjust = 0.5),
         size = 3.5
       ) +
       scale_y_continuous(
         limits = c(0, 100),
         breaks = seq(0, 100, 20),
         labels = function(x) paste0(x, "%")
       ) +
       scale_fill_manual(
         values = c(
           "Completamente certa que posso fazer" = "#ffc107",
           "Provavelmente posso fazer" = "#F77333",
           "Talvez possa fazer" = "#9442d4",
           "Provavelmente não posso fazer" = "#42A5F5",
           "Definitivamente não posso fazer" = "#69C7BE"
         )
       ) +
       labs(x = "", y = "Percentagem", fill = "Resposta") +
       theme_minimal() +
       theme(
         plot.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.background = element_rect(fill = "#f5f3f4", colour = NA),
         panel.grid.minor = element_blank(),
         legend.position = "bottom",
         legend.direction = "horizontal"
       )
     
     ggplotly(p, tooltip = "text") %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   
   output$leitura_expressar_infeliz <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     resumo <- df %>%
       filter(
         !is.na(Dizer_outros_pararem_quando_fazer_me_infeliz),
         Dizer_outros_pararem_quando_fazer_me_infeliz != "",
         !is.na(Tipo_Avaliacao),
         Tipo_Avaliacao != ""
       ) %>%
       mutate(
         Resposta = case_when(
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^01|^1") ~
             "Definitivamente não posso fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^02|^2") ~
             "Provavelmente não posso fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^03|^3") ~
             "Talvez possa fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^04|^4") ~
             "Provavelmente posso fazer",
           str_detect(str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz), "^05|^5") ~
             "Completamente certa que posso fazer",
           TRUE ~ str_squish(Dizer_outros_pararem_quando_fazer_me_infeliz)
         )
       ) %>%
       count(Tipo_Avaliacao, Resposta, name = "Total") %>%
       group_by(Tipo_Avaliacao) %>%
       mutate(Percentagem = Total / sum(Total) * 100) %>%
       ungroup()
     
     leituras <- resumo %>%
       arrange(Tipo_Avaliacao, Resposta) %>%
       group_by(Tipo_Avaliacao) %>%
       summarise(
         texto = paste0(
           "<b>", first(Tipo_Avaliacao), "</b>: ",
           paste0(
             Resposta, " = ", Total, " (",
             round(Percentagem, 1), "%)",
             collapse = "; "
           )
         ),
         .groups = "drop"
       )
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Dizer aos outros para pararem quando estão a fazer-me infeliz.:</b> ",
           paste(leituras$texto, collapse = ". "),
           "."
         )
       )
     )
   })
   
   output$grafico_grupos_comunidade <- renderPlotly({
     
     df <- dados()
     req(nrow(df) > 0)
     
     vars_grupos <- c(
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo religioso",
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo de credito/poupança/x",
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo comunitario",
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo de desporto",
       "Se faz parte de alguns dos grupos na sua comunidade?:Escola/grupo de estudo",
       "Se faz parte de alguns dos grupos na sua comunidade?:Outro grupo"
     )
     
     n_respondentes <- df %>%
       select(all_of(vars_grupos)) %>%
       filter(
         if_any(everything(), ~ !is.na(.) & . != "")
       ) %>%
       nrow()
     
     req(n_respondentes > 0)
     
     resumo <- df %>%
       select(all_of(vars_grupos)) %>%
       pivot_longer(
         cols = everything(),
         names_to = "Grupo",
         values_to = "Valor"
       ) %>%
       filter(
         !is.na(Valor),
         Valor != "",
         Valor == 1
       ) %>%
       mutate(
         Grupo = case_when(
           str_detect(Grupo, "Grupo religioso") ~
             "Grupo religioso",
           
           str_detect(Grupo, "credito/poupança") ~
             "Grupo de crédito/poupança",
           
           str_detect(Grupo, "Grupo comunitario") ~
             "Grupo comunitário",
           
           str_detect(Grupo, "Grupo de desporto") ~
             "Grupo de desporto",
           
           str_detect(Grupo, "Escola/grupo de estudo") ~
             "Escola/grupo de estudo",
           
           str_detect(Grupo, "Outro grupo") ~
             "Outro grupo",
           
           TRUE ~ Grupo
         )
       ) %>%
       count(Grupo, name = "Total") %>%
       mutate(
         Percentagem = Total / n_respondentes * 100,
         label = paste0(
           Total,
           " (",
           round(Percentagem, 1),
           "%)"
         )
       ) %>%
       arrange(Total) %>%
       mutate(
         Grupo = factor(Grupo, levels = Grupo)
       )
     
     p <- ggplot(
       resumo,
       aes(
         x = Total,
         y = Grupo,
         text = paste0(
           "Grupo: ", Grupo,
           "<br>N = ", Total,
           "<br>Percentagem = ",
           round(Percentagem, 1),
           "%"
         )
       )
     ) +
       
       geom_col(
         fill = "#69C7BE",
         width = 0.65
       ) +
       
       geom_text(
         aes(label = label),
         hjust = -0.1,
         fontface = "bold",
         size = 4
       ) +
       
       scale_x_continuous(
         expand = expansion(
           mult = c(0, 0.15)
         )
       ) +
       
       labs(
         x = "Número de participantes",
         y = "",
         title = ""
       ) +
       
       theme_minimal() +
       
       theme(
         plot.background =
           element_rect(
             fill = "#f5f3f4",
             colour = NA
           ),
         panel.background =
           element_rect(
             fill = "#f5f3f4",
             colour = NA
           ),
         panel.grid.major.y =
           element_blank(),
         panel.grid.minor =
           element_blank(),
         axis.text.y =
           element_text(size = 11),
         axis.text.x =
           element_text(size = 9)
       )
     
     ggplotly(
       p,
       tooltip = "text"
     ) %>%
       layout(
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4"
       )
   })
   
   output$leitura_grupos_comunidade <- renderUI({
     
     df <- dados()
     req(nrow(df) > 0)
     
     vars_grupos <- c(
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo religioso",
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo de credito/poupança/x",
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo comunitario",
       "Se faz parte de alguns dos grupos na sua comunidade?:Grupo de desporto",
       "Se faz parte de alguns dos grupos na sua comunidade?:Escola/grupo de estudo",
       "Se faz parte de alguns dos grupos na sua comunidade?:Outro grupo"
     )
     
     n_respondentes <- df %>%
       select(all_of(vars_grupos)) %>%
       filter(
         if_any(everything(), ~ !is.na(.) & . != "")
       ) %>%
       nrow()
     
     resumo <- df %>%
       select(all_of(vars_grupos)) %>%
       pivot_longer(
         cols = everything(),
         names_to = "Grupo",
         values_to = "Valor"
       ) %>%
       filter(
         !is.na(Valor),
         Valor != "",
         Valor == 1
       ) %>%
       mutate(
         Grupo = case_when(
           str_detect(Grupo, "Grupo religioso") ~
             "Grupo religioso",
           str_detect(Grupo, "credito/poupança") ~
             "Grupo de crédito/poupança",
           str_detect(Grupo, "Grupo comunitario") ~
             "Grupo comunitário",
           str_detect(Grupo, "Grupo de desporto") ~
             "Grupo de desporto",
           str_detect(Grupo, "Escola/grupo de estudo") ~
             "Escola/grupo de estudo",
           str_detect(Grupo, "Outro grupo") ~
             "Outro grupo",
           TRUE ~ Grupo
         )
       ) %>%
       count(Grupo, name = "Total") %>%
       mutate(
         Percentagem = Total / n_respondentes * 100
       ) %>%
       arrange(desc(Total))
     
     req(nrow(resumo) > 0)
     
     maior <- resumo %>% slice(1)
     
     textos <- resumo %>%
       mutate(
         texto = paste0(
           "<b>", Grupo, "</b>: ",
           Total,
           " participante(s) (",
           round(Percentagem, 1),
           "%)"
         )
       ) %>%
       pull(texto)
     
     div(
       class = "box-leitura",
       HTML(
         paste0(
           "<b>Por favor diga se voce faz parte de alguns dos grupos na sua comunidade?:</b> ",
           "A participação mais frequente foi em ",
           "<b>", maior$Grupo, "</b>, indicada por ",
           maior$Total, " participante(s) (",
           round(maior$Percentagem, 1),
           "%). ",
           "A distribuição das respostas foi: ",
           paste(textos, collapse = "; "),
           ". ",
           "<br><br><i>",
           "Nota: as opções não são mutuamente exclusivas, ",
           "pelo que uma participante pode pertencer a mais de um grupo.",
           "</i>"
         )
       )
     )
   })
   
   
   
   # ==========================================================
   # OCEAN GUARD — SERVER COMPLETO
   # RAÍZES AZUIS
   # ==========================================================
   
   
   # ==========================================================
   # 1. FUNÇÕES AUXILIARES
   # ==========================================================
   
   obter_coluna_ocean <- function(dados, alternativas) {
     
     encontrada <- intersect(alternativas, names(dados))
     
     if (length(encontrada) == 0) {
       return(NULL)
     }
     
     encontrada[1]
   }
   
   
   # Converter variáveis numéricas com segurança
   
   converter_numero_ocean <- function(x) {
     
     suppressWarnings(
       as.numeric(as.character(x))
     )
     
   }
   
   
   # ==========================================================
   # 2. LIMPAR FILTROS
   # ==========================================================
   
   observeEvent(input$limpar_filtros_ocean, {
     
     updateSelectInput(session, "pescador", selected = "Todos")
     updateSelectInput(session, "centro", selected = "Todos")
     updateSelectInput(session, "arte", selected = "Todos")
     updateSelectInput(session, "mare", selected = "Todas")
     updateSelectInput(session, "embarcacao", selected = "Todas")
     
   })
   
   
   # ==========================================================
   # 3. BASE FILTRADA DE AMOSTRAGENS
   # ==========================================================
   
   amostragens_filtradas <- reactive({
     
     dados <- dados_ocean
     
     # Pescador
     
     coluna <- obter_coluna_ocean(
       dados,
       c("pescador", "Pescador_Principal", "Pescador")
     )
     
     if (!is.null(input$pescador) &&
         input$pescador != "Todos" &&
         !is.null(coluna)) {
       
       dados <- dados %>%
         filter(.data[[coluna]] == input$pescador)
       
     }
     
     
     # Centro de pesca
     
     coluna <- obter_coluna_ocean(
       dados,
       c("centro_pesca", "Centro_Pesca", "Local")
     )
     
     if (!is.null(input$centro) &&
         input$centro != "Todos" &&
         !is.null(coluna)) {
       
       dados <- dados %>%
         filter(.data[[coluna]] == input$centro)
       
     }
     
     
     # Tipo de arte
     
     coluna <- obter_coluna_ocean(
       dados,
       c("tipo_arte", "Tipo_Arte", "Tipo_Arte_Pesca")
     )
     
     if (!is.null(input$arte) &&
         input$arte != "Todos" &&
         !is.null(coluna)) {
       
       dados <- dados %>%
         filter(.data[[coluna]] == input$arte)
       
     }
     
     
     # Tipo de maré
     
     coluna <- obter_coluna_ocean(
       dados,
       c("tipo_mare", "Tipo_Mare")
     )
     
     if (!is.null(input$mare) &&
         input$mare != "Todas" &&
         !is.null(coluna)) {
       
       dados <- dados %>%
         filter(.data[[coluna]] == input$mare)
       
     }
     
     
     # Embarcação
     
     coluna <- obter_coluna_ocean(
       dados,
       c("embarcacao", "Embarcacao", "Tipo_Embarcacao")
     )
     
     if (!is.null(input$embarcacao) &&
         input$embarcacao != "Todas" &&
         !is.null(coluna)) {
       
       dados <- dados %>%
         filter(.data[[coluna]] == input$embarcacao)
       
     }
     
     dados
     
   })
   
   
   # ==========================================================
   # 4. BASE FILTRADA DE ESPÉCIES
   # ==========================================================
   
   especies_filtradas <- reactive({
     
     ids <- amostragens_filtradas()$ID_Amostragem
     
     dados_especies %>%
       filter(ID_Amostragem %in% ids)
     
   })
   
   
   # ==========================================================
   # 5. BASE FILTRADA DE COMPRIMENTOS
   # ==========================================================
   
   comprimentos_filtrados <- reactive({
     
     ids <- amostragens_filtradas()$ID_Amostragem
     
     dados_comprimentos %>%
       filter(ID_Amostragem %in% ids)
     
   })
   
   
   # ==========================================================
   # 6. FUNÇÃO DE RESUMO POR CATEGORIA
   # ==========================================================
   
   resumir_ocean <- function(dados, coluna) {
     
     if (is.null(coluna) ||
         !"ID_Amostragem" %in% names(dados)) {
       
       return(data.frame())
       
     }
     
     dados %>%
       mutate(
         Categoria = as.character(.data[[coluna]])
       ) %>%
       filter(
         !is.na(Categoria),
         Categoria != ""
       ) %>%
       group_by(Categoria) %>%
       summarise(
         Amostragens = n_distinct(ID_Amostragem),
         .groups = "drop"
       )
     
   }
   
   
   # ==========================================================
   # 7. KPIs — VISÃO GERAL
   # ==========================================================
   
   
   # TOTAL DE AMOSTRAGENS
   
   output$kpi_capturas <- renderText({
     
     dados <- amostragens_filtradas()
     
     format(
       n_distinct(dados$ID_Amostragem, na.rm = TRUE),
       big.mark = "."
     )
     
   })
   
   
   # PESO TOTAL
   
   output$kpi_peso <- renderText({
     
     dados <- amostragens_filtradas()
     
     coluna <- obter_coluna_ocean(
       dados,
       c(
         "Peso_Total_Capturas_Kg",
         "Peso_Total_Kg",
         "peso_total_kg"
       )
     )
     
     if (!is.null(coluna)) {
       
       peso <- sum(
         converter_numero_ocean(dados[[coluna]]),
         na.rm = TRUE
       )
       
     } else {
       
       especies <- especies_filtradas()
       
       coluna_peso <- obter_coluna_ocean(
         especies,
         c("Peso_Total_Kg")
       )
       
       peso <- if (!is.null(coluna_peso)) {
         sum(
           converter_numero_ocean(especies[[coluna_peso]]),
           na.rm = TRUE
         )
       } else {
         NA_real_
       }
       
     }
     
     if (is.na(peso)) {
       return("Sem dados")
     }
     
     paste0(
       format(
         round(peso, 2),
         big.mark = ".",
         decimal.mark = ",",
         nsmall = 2
       ),
       " kg"
     )
     
   })
   
   
   # ESPÉCIES IDENTIFICADAS
   
   output$kpi_especies <- renderText({
     
     dados <- especies_filtradas()
     
     coluna <- obter_coluna_ocean(
       dados,
       c("Nome_Especie")
     )
     
     if (is.null(coluna)) {
       return("Sem dados")
     }
     
     n_distinct(
       dados[[coluna]],
       na.rm = TRUE
     )
     
   })
   
   
   # PESCADORES
   
   output$kpi_pescadores <- renderText({
     
     dados <- amostragens_filtradas()
     
     coluna <- obter_coluna_ocean(
       dados,
       c("pescador", "Pescador_Principal", "Pescador")
     )
     
     if (is.null(coluna)) {
       return("Sem dados")
     }
     
     n_distinct(
       dados[[coluna]],
       na.rm = TRUE
     )
     
   })
   

   # ==========================================================
   # 8. GRÁFICO — DISTRIBUIÇÃO DAS CAPTURAS POR ESPÉCIE
   # ==========================================================
   
   output$grafico_especies <- renderPlotly({
     
     dados_grafico <- especies_filtradas()
     
     if (is.null(dados_grafico) || nrow(dados_grafico) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     dados_resumo <- dados_grafico %>%
       mutate(
         Peso_Total_Kg = converter_numero_ocean(Peso_Total_Kg)
       ) %>%
       filter(
         !is.na(Nome_Especie),
         Nome_Especie != "",
         !is.na(Peso_Total_Kg)
       ) %>%
       group_by(Nome_Especie) %>%
       summarise(
         Peso_Total = sum(Peso_Total_Kg, na.rm = TRUE),
         .groups = "drop"
       ) %>%
       arrange(Peso_Total)
     
     if (nrow(dados_resumo) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     plot_ly(
       dados_resumo,
       x = ~Peso_Total,
       y = ~reorder(Nome_Especie, Peso_Total),
       type = "bar",
       orientation = "h",
       marker = list(color = "#8054A2"),
       text = ~round(Peso_Total, 2),
       textposition = "outside",
       hovertemplate = paste(
         "<b>Espécie:</b> %{y}<br>",
         "<b>Peso total:</b> %{x:.2f} Kg",
         "<extra></extra>"
       )
     ) %>%
       layout(
         title = list(
           text = "Peso total das capturas por espécie",
           x = 0.05
         ),
         xaxis = list(
           title = "Peso total (Kg)",
           zeroline = FALSE
         ),
         yaxis = list(
           title = ""
         ),
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4",
         margin = list(l = 120, r = 50, b = 60, t = 70)
       )
   })

   # ==========================================================
   # 9. GRÁFICO — TIPOS DE ARTE DE PESCA
   # ACTIVIDADE PESQUEIRA
   # ==========================================================
   
   output$grafico_artes <- renderPlotly({
     
     dados_grafico <- amostragens_filtradas()
     
     if (is.null(dados_grafico) || nrow(dados_grafico) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     coluna <- intersect(
       c("tipo_arte", "Tipo_Arte", "Tipo_Arte_Pesca"),
       names(dados_grafico)
     )
     
     if (length(coluna) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Coluna de tipo de arte não encontrada",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     dados_resumo <- dados_grafico %>%
       mutate(
         Tipo_Arte_Grafico = as.character(.data[[coluna[1]]])
       ) %>%
       filter(
         !is.na(Tipo_Arte_Grafico),
         Tipo_Arte_Grafico != ""
       ) %>%
       count(
         Tipo_Arte_Grafico,
         name = "Amostragens"
       ) %>%
       arrange(Amostragens)
     
     if (nrow(dados_resumo) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     plot_ly(
       dados_resumo,
       x = ~Amostragens,
       y = ~reorder(Tipo_Arte_Grafico, Amostragens),
       type = "bar",
       orientation = "h",
       marker = list(color = "#8054A2"),
       text = ~Amostragens,
       textposition = "outside",
       hovertemplate = paste(
         "<b>Tipo de arte:</b> %{y}<br>",
         "<b>Amostragens:</b> %{x}",
         "<extra></extra>"
       )
     ) %>%
       layout(
         title = list(
           text = "Distribuição por tipo de arte de pesca",
           x = 0.05
         ),
         xaxis = list(
           title = "Número de amostragens",
           zeroline = FALSE
         ),
         yaxis = list(
           title = ""
         ),
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4",
         margin = list(l = 150, r = 50, b = 60, t = 70)
       )
   })
   
   
   # ==========================================================
   # 10. GRÁFICO — TIPO DE MARÉ
   # ACTIVIDADE PESQUEIRA
   # ==========================================================
   
   output$grafico_mare <- renderPlotly({
     
     dados_grafico <- amostragens_filtradas()
     
     if (is.null(dados_grafico) || nrow(dados_grafico) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     coluna <- intersect(
       c("tipo_mare", "Tipo_Mare"),
       names(dados_grafico)
     )
     
     if (length(coluna) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Coluna de tipo de maré não encontrada",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     dados_resumo <- dados_grafico %>%
       mutate(
         Mare_Grafico = as.character(.data[[coluna[1]]])
       ) %>%
       filter(
         !is.na(Mare_Grafico),
         Mare_Grafico != ""
       ) %>%
       count(
         Mare_Grafico,
         name = "Amostragens"
       )
     
     if (nrow(dados_resumo) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     plot_ly(
       dados_resumo,
       labels = ~Mare_Grafico,
       values = ~Amostragens,
       type = "pie",
       hole = 0.48,
       textinfo = "label+percent",
       marker = list(
         colors = c(
           "#8054A2",
           "#f77333",
           "#5cd6c7",
           "#42a5f5",
           "#f9a825"
         )
       ),
       hovertemplate = paste(
         "<b>Tipo de maré:</b> %{label}<br>",
         "<b>Amostragens:</b> %{value}<br>",
         "<b>Percentagem:</b> %{percent}",
         "<extra></extra>"
       )
     ) %>%
       layout(
         title = list(
           text = "Distribuição das amostragens por tipo de maré",
           x = 0.05
         ),
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4",
         showlegend = TRUE,
         margin = list(l = 30, r = 30, b = 40, t = 70)
       )
   })
   
   
   # ==========================================================
   # 11. GRÁFICO — TIPO DE EMBARCAÇÃO
   # ACTIVIDADE PESQUEIRA
   # ==========================================================
   
   output$grafico_embarcacao <- renderPlotly({
     
     dados_grafico <- amostragens_filtradas()
     
     if (is.null(dados_grafico) || nrow(dados_grafico) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     coluna <- intersect(
       c("embarcacao", "Embarcacao", "Tipo_Embarcacao"),
       names(dados_grafico)
     )
     
     if (length(coluna) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Coluna de embarcação não encontrada",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     dados_resumo <- dados_grafico %>%
       mutate(
         Embarcacao_Grafico = as.character(.data[[coluna[1]]])
       ) %>%
       filter(
         !is.na(Embarcacao_Grafico),
         Embarcacao_Grafico != ""
       ) %>%
       count(
         Embarcacao_Grafico,
         name = "Amostragens"
       ) %>%
       arrange(Amostragens)
     
     if (nrow(dados_resumo) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     plot_ly(
       dados_resumo,
       x = ~Amostragens,
       y = ~reorder(Embarcacao_Grafico, Amostragens),
       type = "bar",
       orientation = "h",
       marker = list(color = "#5cd6c7"),
       text = ~Amostragens,
       textposition = "outside",
       hovertemplate = paste(
         "<b>Embarcação:</b> %{y}<br>",
         "<b>Amostragens:</b> %{x}",
         "<extra></extra>"
       )
     ) %>%
       layout(
         title = list(
           text = "Distribuição por tipo de embarcação",
           x = 0.05
         ),
         xaxis = list(
           title = "Número de amostragens",
           zeroline = FALSE
         ),
         yaxis = list(
           title = ""
         ),
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4",
         margin = list(l = 140, r = 50, b = 60, t = 70)
       )
   })
   
   
   # ==========================================================
   # 12. GRÁFICO — PESCADORES
   # ACTIVIDADE PESQUEIRA
   # ==========================================================
   
   output$grafico_pescadores <- renderPlotly({
     
     dados_grafico <- amostragens_filtradas()
     
     if (is.null(dados_grafico) || nrow(dados_grafico) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     coluna_pescador <- intersect(
       c("pescador", "Pescador_Principal", "Pescador"),
       names(dados_grafico)
     )
     
     coluna_peso <- intersect(
       c(
         "Peso_Total_Capturas_Kg",
         "Peso_Total_Kg",
         "peso_total_kg"
       ),
       names(dados_grafico)
     )
     
     if (length(coluna_pescador) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Coluna de pescador não encontrada",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     dados_limpos <- dados_grafico %>%
       mutate(
         Pescador_Grafico = as.character(.data[[coluna_pescador[1]]])
       ) %>%
       filter(
         !is.na(Pescador_Grafico),
         Pescador_Grafico != ""
       )
     
     if (length(coluna_peso) > 0) {
       
       dados_limpos <- dados_limpos %>%
         mutate(
           Peso_Grafico = converter_numero_ocean(
             .data[[coluna_peso[1]]]
           )
         )
       
       if ("ID_Amostragem" %in% names(dados_limpos)) {
         
         dados_resumo <- dados_limpos %>%
           group_by(
             Pescador_Grafico,
             ID_Amostragem
           ) %>%
           summarise(
             Peso = first(Peso_Grafico),
             .groups = "drop"
           ) %>%
           group_by(Pescador_Grafico) %>%
           summarise(
             Amostragens = n(),
             Peso_Total = sum(Peso, na.rm = TRUE),
             .groups = "drop"
           )
         
       } else {
         
         dados_resumo <- dados_limpos %>%
           group_by(Pescador_Grafico) %>%
           summarise(
             Amostragens = n(),
             Peso_Total = sum(Peso_Grafico, na.rm = TRUE),
             .groups = "drop"
           )
       }
       
     } else {
       
       dados_resumo <- dados_limpos %>%
         count(
           Pescador_Grafico,
           name = "Amostragens"
         )
       
       dados_resumo$Peso_Total <- NA_real_
     }
     
     dados_resumo <- dados_resumo %>%
       arrange(Amostragens)
     
     if (nrow(dados_resumo) == 0) {
       return(
         plot_ly() %>%
           layout(
             paper_bgcolor = "#f5f3f4",
             plot_bgcolor = "#f5f3f4",
             annotations = list(
               text = "Sem dados disponíveis",
               x = 0.5, y = 0.5,
               showarrow = FALSE
             )
           )
       )
     }
     
     dados_resumo <- dados_resumo %>%
       mutate(
         Peso_Hover = ifelse(
           is.na(Peso_Total),
           "Não disponível",
           paste0(round(Peso_Total, 2), " Kg")
         )
       )
     
     plot_ly(
       dados_resumo,
       x = ~Amostragens,
       y = ~reorder(Pescador_Grafico, Amostragens),
       type = "bar",
       orientation = "h",
       marker = list(color = "#42a5f5"),
       text = ~Amostragens,
       textposition = "outside",
       customdata = ~Peso_Hover,
       hovertemplate = paste(
         "<b>Pescador:</b> %{y}<br>",
         "<b>Amostragens:</b> %{x}<br>",
         "<b>Peso total:</b> %{customdata}",
         "<extra></extra>"
       )
     ) %>%
       layout(
         title = list(
           text = "Amostragens por pescador",
           x = 0.05
         ),
         xaxis = list(
           title = "Número de amostragens",
           zeroline = FALSE
         ),
         yaxis = list(
           title = ""
         ),
         paper_bgcolor = "#f5f3f4",
         plot_bgcolor = "#f5f3f4",
         margin = list(l = 150, r = 50, b = 60, t = 70)
       )
   })
   
   ######################## PRESENCAS CCPS
   
   
   # ============================================================
   # 8. PRESENÇAS PI
   # ============================================================
   
   
   # ------------------------------------------------------------
   # 8.1 BASE REACTIVA
   # ------------------------------------------------------------
   
   base_presencas <- reactive({
     Presencas_PI
   })
   
   
   # ============================================================
   # 8.2 FUNÇÕES AUXILIARES
   # ============================================================
   
   
   # ------------------------------------------------------------
   # IDENTIFICAR E ORDENAR AS SESSÕES
   # ------------------------------------------------------------
   
   colunas_sessoes <- function(df) {
     
     nomes <- names(df)
     
     padrao <- stringr::str_detect(
       stringr::str_trim(nomes),
       stringr::regex(
         "^sess[aã]o[ _.-]*[0-9]+$",
         ignore_case = TRUE
       )
     )
     
     sessoes <- nomes[padrao]
     
     if (length(sessoes) > 0) {
       
       numeros <- as.integer(
         stringr::str_extract(sessoes, "[0-9]+")
       )
       
       sessoes <- sessoes[order(numeros)]
     }
     
     sessoes
   }
   
   
   # ------------------------------------------------------------
   # NORMALIZAR PRESENÇAS
   # ------------------------------------------------------------
   
   normalizar_presenca <- function(x) {
     
     x <- stringr::str_to_lower(
       stringr::str_trim(as.character(x))
     )
     
     dplyr::case_when(
       
       x %in% c("presente", "sim", "p", "1", "yes") ~ "Presente",
       
       x %in% c("ausente", "não", "nao", "a", "0", "no") ~ "Ausente",
       
       TRUE ~ NA_character_
     )
   }
   
   
   # ------------------------------------------------------------
   # CALCULAR PRESENÇAS, FALTAS E ESTADO
   # ------------------------------------------------------------
   
   calcular_presencas <- function(df, sessoes) {
     
     if (nrow(df) == 0) {
       
       return(
         df %>%
           mutate(
             Total_Presencas = integer(),
             Total_Faltas = integer(),
             Estado = character()
           )
       )
     }
     
     if (length(sessoes) == 0) {
       
       return(
         df %>%
           mutate(
             Total_Presencas = 0L,
             Total_Faltas = 0L,
             Estado = "Em acompanhamento"
           )
       )
     }
     
     df %>%
       mutate(
         across(
           all_of(sessoes),
           normalizar_presenca
         ),
         
         Total_Presencas = rowSums(
           across(
             all_of(sessoes),
             ~ .x == "Presente"
           ),
           na.rm = TRUE
         ),
         
         Total_Faltas = rowSums(
           across(
             all_of(sessoes),
             ~ .x == "Ausente"
           ),
           na.rm = TRUE
         ),
         
         Estado = case_when(
           
           Total_Presencas >= 8 ~ "Concluído",
           
           Total_Faltas > 4 ~ "Desistente",
           
           TRUE ~ "Em acompanhamento"
         )
       )
   }
   
   
   # ------------------------------------------------------------
   # FUNÇÃO VISUAL DOS KPIs
   # ------------------------------------------------------------
   
   criar_kpi_pi <- function(valor, titulo, icone, cor) {
     
     div(
       class = paste("kpi-card", cor),
       
       div(
         class = "kpi-icon",
         icon(icone)
       ),
       
       div(
         class = "kpi-content",
         
         h3(
           class = "kpi-number",
           format(
             valor,
             big.mark = " ",
             scientific = FALSE
           )
         ),
         
         p(
           class = "kpi-title",
           tr(titulo)
         )
       )
     )
   }
   
   
   # ============================================================
   # 8.3 PRESENÇAS PI — GERAIS
   # ============================================================
   
   
   # ------------------------------------------------------------
   # 8.3.1 INTERFACE GERAL
   # ------------------------------------------------------------
   
   output$ui_presencas_gerais <- renderUI({
     
     df <- base_presencas()
     
     if (!nrow(df)) {
       
       distritos <- character()
       comunidades <- character()
       facilitadores <- character()
       
     } else {
       
       distritos <- if ("Local" %in% names(df)) {
         sort(unique(na.omit(df$Local)))
       } else {
         character()
       }
       
       comunidades <- if ("Comunidade" %in% names(df)) {
         sort(unique(na.omit(df$Comunidade)))
       } else {
         character()
       }
       
       facilitadores <- if ("Facilitadores" %in% names(df)) {
         sort(unique(na.omit(df$Facilitadores)))
       } else {
         character()
       }
     }
     
     tagList(
       
       # FILTROS
       
       fluidRow(
         
         column(
           width = 4,
           
           selectInput(
             "filtro_distrito_gerais",
             tr("Distrito"),
             choices = c(
               tr("Todos"),
               distritos
             ),
             selected = tr("Todos")
           )
         ),
         
         column(
           width = 4,
           
           selectInput(
             "filtro_comunidade_gerais",
             tr("Comunidade"),
             choices = c(
               tr("Todas"),
               comunidades
             ),
             selected = tr("Todas")
           )
         ),
         
         column(
           width = 4,
           
           selectInput(
             "filtro_facilitador_gerais",
             tr("Facilitador"),
             choices = c(
               tr("Todos"),
               facilitadores
             ),
             selected = tr("Todos")
           )
         )
       ),
       
       br(),
       
       # INDICADORES KPI
       
       div(
         class = "value-box-container kpi-tres",
         
         uiOutput("kpi_concluintes_pi"),
         
         uiOutput("kpi_mulheres_pi"),
         
         uiOutput("kpi_homens_pi")
       ),
       
       br(),
       
       # RESUMO
       
       fluidRow(
         
         column(
           width = 12,
           
           div(
             class = "painel",
             uiOutput("resumo_presencas_pi")
           )
         )
       ),
       
       br(),
       
       # GRÁFICOS
       
       fluidRow(
         
         column(
           width = 6,
           
           div(
             class = "painel",
             
             h4(
               class = "subtitulo",
               tr("Presenças por sessão")
             ),
             
             plotlyOutput(
               "grafico_presencas_sessao_pi",
               height = "380px"
             )
           )
         ),
         
         column(
           width = 6,
           
           div(
             class = "painel",
             
             h4(
               class = "subtitulo",
               tr("Participação por sexo")
             ),
             
             plotlyOutput(
               "grafico_participacao_sexo_pi",
               height = "380px"
             )
           )
         )
       ),
       
       br(),
       
       # DOWNLOAD
       
       fluidRow(
         
         column(
           width = 12,
           
           div(
             style = "text-align:right; margin-bottom:15px;",
             
             downloadButton(
               "download_presencas_gerais",
               tr("Descarregar Excel")
             )
           )
         )
       )
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.3.2 FILTROS — GERAIS
   # ------------------------------------------------------------
   
   dados_presencas_gerais <- reactive({
     
     df <- base_presencas()
     
     req(
       input$filtro_distrito_gerais,
       input$filtro_comunidade_gerais,
       input$filtro_facilitador_gerais
     )
     
     if (input$filtro_distrito_gerais != tr("Todos")) {
       
       df <- df %>%
         filter(Local == input$filtro_distrito_gerais)
     }
     
     if (input$filtro_comunidade_gerais != tr("Todas")) {
       
       df <- df %>%
         filter(Comunidade == input$filtro_comunidade_gerais)
     }
     
     if (input$filtro_facilitador_gerais != tr("Todos")) {
       
       df <- df %>%
         filter(Facilitadores == input$filtro_facilitador_gerais)
     }
     
     sessoes <- colunas_sessoes(df)
     
     calcular_presencas(df, sessoes)
   })
   
   
   # ------------------------------------------------------------
   # 8.3.3 KPI — CONCLUINTES
   # ------------------------------------------------------------
   
   output$kpi_concluintes_pi <- renderUI({
     
     df <- dados_presencas_gerais()
     
     total <- sum(
       df$Total_Presencas >= 8,
       na.rm = TRUE
     )
     
     criar_kpi_pi(
       valor = total,
       titulo = "Participantes concluintes",
       icone = "graduation-cap",
       cor = "kpi-verde"
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.3.4 KPI — MULHERES CONCLUINTES
   # ------------------------------------------------------------
   
   output$kpi_mulheres_pi <- renderUI({
     
     df <- dados_presencas_gerais()
     
     total <- df %>%
       filter(
         stringr::str_to_lower(
           stringr::str_trim(as.character(Sexo))
         ) %in% c("feminino", "f")
       ) %>%
       summarise(
         total = sum(
           Total_Presencas >= 8,
           na.rm = TRUE
         )
       ) %>%
       pull(total)
     
     criar_kpi_pi(
       valor = total,
       titulo = "Mulheres concluintes",
       icone = "venus",
       cor = "kpi-roxo"
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.3.5 KPI — HOMENS CONCLUINTES
   # ------------------------------------------------------------
   
   output$kpi_homens_pi <- renderUI({
     
     df <- dados_presencas_gerais()
     
     total <- df %>%
       filter(
         stringr::str_to_lower(
           stringr::str_trim(as.character(Sexo))
         ) %in% c("masculino", "m")
       ) %>%
       summarise(
         total = sum(
           Total_Presencas >= 8,
           na.rm = TRUE
         )
       ) %>%
       pull(total)
     
     criar_kpi_pi(
       valor = total,
       titulo = "Homens concluintes",
       icone = "mars",
       cor = "kpi-laranja"
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.3.6 RESUMO DA CONCLUSÃO
   # ------------------------------------------------------------
   
   output$resumo_presencas_pi <- renderUI({
     
     df <- dados_presencas_gerais()
     
     sessoes <- colunas_sessoes(df)
     
     total_sessoes <- length(sessoes)
     
     criterio <- 8
     
     concluintes_df <- df %>%
       filter(Total_Presencas >= criterio)
     
     concluintes <- nrow(concluintes_df)
     
     mulheres <- sum(
       stringr::str_to_lower(
         stringr::str_trim(as.character(concluintes_df$Sexo))
       ) %in% c("feminino", "f"),
       na.rm = TRUE
     )
     
     homens <- sum(
       stringr::str_to_lower(
         stringr::str_trim(as.character(concluintes_df$Sexo))
       ) %in% c("masculino", "m"),
       na.rm = TRUE
     )
     
     texto_resumo <- paste0(
       "Considerando o critério de conclusão de pelo menos ",
       criterio,
       " das ",
       total_sessoes,
       " sessões, foram identificados ",
       format(concluintes, big.mark = " "),
       " participantes concluintes (",
       format(mulheres, big.mark = " "),
       " mulheres e ",
       format(homens, big.mark = " "),
       " homens)."
     )
     
     div(
       class = "alert",
       
       style = paste0(
         "background-color:", COR_FUNDO,
         "; border-left: 5px solid ", COR_ROXO,
         "; color:#333333;"
       ),
       
       tags$h4(
         tr("Resumo da conclusão"),
         style = paste0(
           "color:", COR_ROXO,
           "; font-weight:700;"
         )
       ),
       
       tags$p(texto_resumo)
     )
   })
   
   
   # ============================================================
   # 8.3.7 GRÁFICO — PRESENÇAS POR SESSÃO E SEXO
   # ============================================================
   
   output$grafico_presencas_sessao_pi <- renderPlotly({
     
     df <- dados_presencas_gerais()
     
     sessoes <- colunas_sessoes(df)
     
     shiny::validate(
       
       shiny::need(
         nrow(df) > 0,
         "Sem dados disponíveis para os filtros seleccionados."
       ),
       
       shiny::need(
         length(sessoes) > 0,
         "Não existem sessões disponíveis."
       ),
       
       shiny::need(
         "Sexo" %in% names(df),
         "A coluna Sexo não existe na base."
       )
     )
     
     # PREPARAR SEXO
     
     df <- df %>%
       mutate(
         
         Sexo = stringr::str_to_lower(
           stringr::str_trim(as.character(Sexo))
         ),
         
         Sexo = dplyr::case_when(
           
           Sexo %in% c("feminino", "female", "f", "mulher") ~ "Feminino",
           
           Sexo %in% c("masculino", "male", "m", "homem") ~ "Masculino",
           
           TRUE ~ NA_character_
         )
       ) %>%
       filter(!is.na(Sexo))
     
     shiny::validate(
       shiny::need(
         nrow(df) > 0,
         "Não existem registos de sexo válidos."
       )
     )
     
     # TRANSFORMAR PARA FORMATO LONGO
     
     dados_longos <- df %>%
       select(Sexo, all_of(sessoes)) %>%
       tidyr::pivot_longer(
         cols = all_of(sessoes),
         names_to = "Sessao",
         values_to = "Presenca"
       ) %>%
       mutate(
         Presenca = normalizar_presenca(Presenca)
       ) %>%
       filter(Presenca == "Presente") %>%
       count(Sessao, Sexo, name = "Total")
     
     # COMPLETAR SESSÕES E SEXOS
     
     dados_longos <- dados_longos %>%
       tidyr::complete(
         Sessao = sessoes,
         Sexo = c("Feminino", "Masculino"),
         fill = list(Total = 0)
       ) %>%
       mutate(
         Sessao = factor(
           Sessao,
           levels = sessoes
         ),
         
         Sexo = factor(
           Sexo,
           levels = c("Feminino", "Masculino")
         )
       ) %>%
       arrange(Sessao, Sexo)
     
     # TOTAL POR SESSÃO
     
     totais <- dados_longos %>%
       group_by(Sessao) %>%
       summarise(
         Total_Geral = sum(Total),
         .groups = "drop"
       )
     
     limite_y <- max(
       totais$Total_Geral,
       na.rm = TRUE
     )
     
     if (!is.finite(limite_y) || limite_y <= 0) {
       limite_y <- 1
     }
     
     # GRÁFICO
     
     grafico <- plotly::plot_ly(
       
       data = dados_longos,
       
       x = ~Sessao,
       y = ~Total,
       
       color = ~Sexo,
       
       colors = c(
         "Feminino" = "#8054A2",
         "Masculino" = "#F77333"
       ),
       
       type = "bar",
       
       text = ~ifelse(Total > 0, Total, ""),
       textposition = "inside",
       
       textfont = list(
         color = "#FFFFFF",
         size = 12
       ),
       
       hovertemplate = paste0(
         "Sessão: %{x}<br>",
         "Sexo: %{fullData.name}<br>",
         "Presenças: %{y}<extra></extra>"
       )
     )
     
     # TOTAIS ACIMA DAS BARRAS
     
     grafico <- plotly::add_trace(
       
       grafico,
       
       data = totais,
       
       x = ~Sessao,
       y = ~Total_Geral,
       
       type = "scatter",
       mode = "text",
       
       text = ~ifelse(Total_Geral > 0, Total_Geral, ""),
       
       textposition = "top center",
       
       textfont = list(
         color = "#1F2136",
         size = 13
       ),
       
       showlegend = FALSE,
       inherit = FALSE,
       hoverinfo = "skip"
     )
     
     # LAYOUT
     
     grafico <- plotly::layout(
       
       grafico,
       
       barmode = "stack",
       
       paper_bgcolor = "#F5F3F4",
       plot_bgcolor = "#F5F3F4",
       
       margin = list(
         t = 45,
         b = 85,
         l = 60,
         r = 25
       ),
       
       xaxis = list(
         title = "",
         tickangle = -30,
         categoryorder = "array",
         categoryarray = sessoes
       ),
       
       yaxis = list(
         title = "Número de presenças",
         rangemode = "tozero",
         range = c(0, limite_y * 1.18)
       ),
       
       legend = list(
         title = list(text = "Sexo"),
         orientation = "h",
         x = 0.3,
         y = -0.25
       )
     )
     
     plotly::config(
       grafico,
       displayModeBar = TRUE,
       displaylogo = FALSE,
       responsive = TRUE
     )
   })
   
   
   # ============================================================
   # 8.3.8 GRÁFICO — PARTICIPAÇÃO POR SEXO
   # ============================================================
   
   output$grafico_participacao_sexo_pi <- renderPlotly({
     
     df <- dados_presencas_gerais()
     
     sessoes <- colunas_sessoes(df)
     
     shiny::validate(
       
       shiny::need(
         nrow(df) > 0,
         "Sem dados disponíveis para os filtros seleccionados."
       ),
       
       shiny::need(
         length(sessoes) > 0,
         "Não existem sessões disponíveis."
       ),
       
       shiny::need(
         "Sexo" %in% names(df),
         "A coluna Sexo não existe na base."
       )
     )
     
     # PREPARAR SEXO
     
     df <- df %>%
       mutate(
         
         Sexo = stringr::str_to_lower(
           stringr::str_trim(as.character(Sexo))
         ),
         
         Sexo = dplyr::case_when(
           
           Sexo %in% c("feminino", "female", "f", "mulher") ~ "Feminino",
           
           Sexo %in% c("masculino", "male", "m", "homem") ~ "Masculino",
           
           TRUE ~ NA_character_
         )
       ) %>%
       filter(!is.na(Sexo))
     
     shiny::validate(
       shiny::need(
         nrow(df) > 0,
         "Não existem registos de sexo válidos."
       )
     )
     
     # TOTAL POR SEXO
     
     previstos <- df %>%
       count(Sexo, name = "Total_Previsto")
     
     # PRESENÇAS POR SESSÃO
     
     dados_longos <- df %>%
       select(Sexo, all_of(sessoes)) %>%
       tidyr::pivot_longer(
         cols = all_of(sessoes),
         names_to = "Sessao",
         values_to = "Presenca"
       ) %>%
       mutate(
         Presenca = normalizar_presenca(Presenca)
       ) %>%
       filter(Presenca == "Presente") %>%
       count(Sessao, Sexo, name = "Total_Presente")
     
     # CALCULAR PERCENTAGEM
     
     dados_longos <- dados_longos %>%
       tidyr::complete(
         Sessao = sessoes,
         Sexo = c("Feminino", "Masculino"),
         fill = list(Total_Presente = 0)
       ) %>%
       left_join(
         previstos,
         by = "Sexo"
       ) %>%
       mutate(
         
         Percentagem = dplyr::if_else(
           !is.na(Total_Previsto) & Total_Previsto > 0,
           Total_Presente / Total_Previsto * 100,
           0
         ),
         
         Percentagem = round(Percentagem, 1),
         
         Sessao = factor(
           Sessao,
           levels = sessoes
         )
       ) %>%
       arrange(Sessao)
     
     # SEPARAR SEXOS
     
     dados_feminino <- dados_longos %>%
       filter(Sexo == "Feminino")
     
     dados_masculino <- dados_longos %>%
       filter(Sexo == "Masculino")
     
     grafico <- plotly::plot_ly()
     
     # LINHA FEMININA
     
     if (nrow(dados_feminino) > 0) {
       
       grafico <- plotly::add_trace(
         
         grafico,
         
         data = dados_feminino,
         
         x = ~Sessao,
         y = ~Percentagem,
         
         type = "scatter",
         mode = "lines+markers+text",
         
         name = "Feminino",
         
         line = list(
           color = "#8054A2",
           width = 3
         ),
         
         marker = list(
           color = "#8054A2",
           size = 9
         ),
         
         text = ~paste0(Percentagem, "%"),
         textposition = "top center",
         
         textfont = list(
           color = "#8054A2",
           size = 11
         ),
         
         hovertemplate = paste0(
           "Sessão: %{x}<br>",
           "Sexo: Feminino<br>",
           "Participação: %{y:.1f}%<extra></extra>"
         )
       )
     }
     
     # LINHA MASCULINA
     
     if (nrow(dados_masculino) > 0) {
       
       grafico <- plotly::add_trace(
         
         grafico,
         
         data = dados_masculino,
         
         x = ~Sessao,
         y = ~Percentagem,
         
         type = "scatter",
         mode = "lines+markers+text",
         
         name = "Masculino",
         
         line = list(
           color = "#F77333",
           width = 3
         ),
         
         marker = list(
           color = "#F77333",
           size = 9
         ),
         
         text = ~paste0(Percentagem, "%"),
         textposition = "bottom center",
         
         textfont = list(
           color = "#F77333",
           size = 11
         ),
         
         hovertemplate = paste0(
           "Sessão: %{x}<br>",
           "Sexo: Masculino<br>",
           "Participação: %{y:.1f}%<extra></extra>"
         )
       )
     }
     
     # LAYOUT
     
     grafico <- plotly::layout(
       
       grafico,
       
       paper_bgcolor = "#F5F3F4",
       plot_bgcolor = "#F5F3F4",
       
       margin = list(
         t = 45,
         b = 85,
         l = 60,
         r = 25
       ),
       
       xaxis = list(
         title = "",
         tickangle = -30,
         categoryorder = "array",
         categoryarray = sessoes
       ),
       
       yaxis = list(
         title = "Participação (%)",
         range = c(0, 110),
         ticksuffix = "%",
         rangemode = "tozero"
       ),
       
       legend = list(
         title = list(text = "Sexo"),
         orientation = "h",
         x = 0.3,
         y = -0.25
       ),
       
       hoverlabel = list(
         bgcolor = "white",
         font = list(
           color = "#1F2136"
         )
       )
     )
     
     plotly::config(
       grafico,
       displayModeBar = TRUE,
       displaylogo = FALSE,
       responsive = TRUE
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.3.9 DOWNLOAD — GERAIS
   # ------------------------------------------------------------
   
   output$download_presencas_gerais <- downloadHandler(
     
     filename = function() {
       
       paste0(
         "Presencas_PI_Gerais_",
         Sys.Date(),
         ".xlsx"
       )
     },
     
     content = function(file) {
       
       df <- dados_presencas_gerais()
       
       openxlsx::write.xlsx(
         df,
         file,
         overwrite = TRUE
       )
     }
   )
   
   
   # ============================================================
   # 8.4 PRESENÇAS PI — ACOMPANHAMENTO
   # ============================================================
   
   
   # ------------------------------------------------------------
   # 8.4.1 INTERFACE — ACOMPANHAMENTO
   # ------------------------------------------------------------
   
   output$ui_presencas_acompanhamento <- renderUI({
     
     df <- base_presencas()
     
     if (!nrow(df)) {
       
       distritos <- character()
       comunidades <- character()
       facilitadores <- character()
       
     } else {
       
       distritos <- sort(unique(na.omit(df$Local)))
       comunidades <- sort(unique(na.omit(df$Comunidade)))
       facilitadores <- sort(unique(na.omit(df$Facilitadores)))
     }
     
     tagList(
       
       # FILTROS
       
       fluidRow(
         
         column(
           4,
           
           selectInput(
             "filtro_distrito_acomp",
             tr("Distrito"),
             choices = c(
               tr("Todos"),
               distritos
             ),
             selected = tr("Todos")
           )
         ),
         
         column(
           4,
           
           selectInput(
             "filtro_comunidade_acomp",
             tr("Comunidade"),
             choices = c(
               tr("Todas"),
               comunidades
             ),
             selected = tr("Todas")
           )
         ),
         
         column(
           4,
           
           selectInput(
             "filtro_facilitador_acomp",
             tr("Facilitador"),
             choices = c(
               tr("Todos"),
               facilitadores
             ),
             selected = tr("Todos")
           )
         )
       ),
       
       br(),
       
       # KPIs
       
       div(
         class = "value-box-container kpi-tres",
         
         uiOutput("kpi_total_acomp"),
         
         uiOutput("kpi_concluintes_acomp"),
         
         uiOutput("kpi_desistentes_acomp")
       ),
       
       br(),
       
       # GRÁFICO
       
       fluidRow(
         
         column(
           12,
           
           withSpinner(
             plotlyOutput(
               "grafico_acompanhamento_sessoes",
               height = "380px"
             )
           )
         )
       ),
       
       br(),
       
       # TABELA
       
       fluidRow(
         
         column(
           12,
           DTOutput("tabela_acompanhamento_pi")
         )
       ),
       
       br(),
       
       # DOWNLOAD
       
       fluidRow(
         
         column(
           12,
           
           downloadButton(
             "download_acompanhamento_pi",
             tr("Descarregar Excel")
           )
         )
       )
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.4.2 FILTROS — ACOMPANHAMENTO
   # ------------------------------------------------------------
   
   dados_presencas_acomp <- reactive({
     
     df <- base_presencas()
     
     req(
       input$filtro_distrito_acomp,
       input$filtro_comunidade_acomp,
       input$filtro_facilitador_acomp
     )
     
     if (input$filtro_distrito_acomp != tr("Todos")) {
       
       df <- df %>%
         filter(Local == input$filtro_distrito_acomp)
     }
     
     if (input$filtro_comunidade_acomp != tr("Todas")) {
       
       df <- df %>%
         filter(Comunidade == input$filtro_comunidade_acomp)
     }
     
     if (input$filtro_facilitador_acomp != tr("Todos")) {
       
       df <- df %>%
         filter(Facilitadores == input$filtro_facilitador_acomp)
     }
     
     sessoes <- colunas_sessoes(df)
     
     calcular_presencas(df, sessoes)
   })
   
   
   # ------------------------------------------------------------
   # 8.4.3 KPI — TOTAL DE PARTICIPANTES
   # ------------------------------------------------------------
   
   output$kpi_total_acomp <- renderUI({
     
     df <- dados_presencas_acomp()
     
     total <- nrow(df)
     
     criar_kpi_pi(
       valor = total,
       titulo = "Total de participantes",
       icone = "users",
       cor = "kpi-azul"
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.4.4 KPI — CONCLUINTES
   # ------------------------------------------------------------
   
   output$kpi_concluintes_acomp <- renderUI({
     
     df <- dados_presencas_acomp()
     
     total <- sum(
       df$Total_Presencas >= 8,
       na.rm = TRUE
     )
     
     criar_kpi_pi(
       valor = total,
       titulo = "Concluintes",
       icone = "check-circle",
       cor = "kpi-verde"
     )
   })
   
   
   # ------------------------------------------------------------
   # 8.4.5 KPI — DESISTENTES
   # ------------------------------------------------------------
   
   output$kpi_desistentes_acomp <- renderUI({
     
     df <- dados_presencas_acomp()
     
     total <- sum(
       df$Total_Faltas > 4,
       na.rm = TRUE
     )
     
     criar_kpi_pi(
       valor = total,
       titulo = "Desistentes",
       icone = "user-times",
       cor = "kpi-laranja"
     )
   })
   
   
   # ============================================================
   # 8.4.6 GRÁFICO — ACOMPANHAMENTO POR SESSÃO
   # ============================================================
   
   
   output$grafico_acompanhamento_sessoes <- renderPlotly({
     
     df <- dados_presencas_acomp()
     
     sessoes <- colunas_sessoes(df)
     
     shiny::validate(
       
       shiny::need(
         nrow(df) > 0,
         "Sem dados disponíveis para os filtros seleccionados."
       ),
       
       shiny::need(
         length(sessoes) > 0,
         "Não existem sessões disponíveis."
       )
     )
     
     # ----------------------------------------------------------
     # PREPARAR DADOS
     # ----------------------------------------------------------
     
     dados_longos <- df %>%
       select(all_of(sessoes)) %>%
       mutate(
         Participante = row_number()
       ) %>%
       tidyr::pivot_longer(
         cols = all_of(sessoes),
         names_to = "Sessao",
         values_to = "Presenca"
       ) %>%
       mutate(
         Presenca = normalizar_presenca(Presenca)
       ) %>%
       filter(!is.na(Presenca)) %>%
       count(Sessao, Presenca, name = "Total") %>%
       tidyr::complete(
         Sessao = sessoes,
         Presenca = c("Presente", "Ausente"),
         fill = list(Total = 0)
       ) %>%
       mutate(
         Sessao = factor(
           Sessao,
           levels = sessoes
         ),
         
         Presenca = factor(
           Presenca,
           levels = c("Presente", "Ausente")
         ),
         
         # Valores a apresentar nas barras
         Rotulo = ifelse(
           Total > 0,
           as.character(Total),
           ""
         )
       )
     
     # ----------------------------------------------------------
     # GRÁFICO DE BARRAS EMPILHADAS
     # ----------------------------------------------------------
     
     grafico <- plotly::plot_ly(
       
       data = dados_longos,
       
       x = ~Sessao,
       y = ~Total,
       
       color = ~Presenca,
       
       colors = c(
         "Presente" = "#69C7BE",
         "Ausente" = "#F77333"
       ),
       
       type = "bar",
       
       # VALORES NAS BARRAS
       text = ~Rotulo,
       texttemplate = "%{text}",
       textposition = "inside",
       
       insidetextfont = list(
         color = "#FFFFFF",
         size = 13,
         family = "Arial",
         weight = 700
       ),
       
       textangle = 0,
       
       hovertemplate = paste0(
         "Sessão: %{x}<br>",
         "Estado: %{fullData.name}<br>",
         "Participantes: %{y}<extra></extra>"
       )
     )
     
     # ----------------------------------------------------------
     # LAYOUT FINAL
     # ----------------------------------------------------------
     
     grafico <- plotly::layout(
       
       grafico,
       
       barmode = "stack",
       
       paper_bgcolor = "#F5F3F4",
       plot_bgcolor = "#F5F3F4",
       
       margin = list(
         t = 35,
         b = 85,
         l = 60,
         r = 25
       ),
       
       xaxis = list(
         title = "",
         tickangle = -30,
         categoryorder = "array",
         categoryarray = sessoes
       ),
       
       yaxis = list(
         title = "Número de participantes",
         rangemode = "tozero"
       ),
       
       legend = list(
         title = list(text = "Presença"),
         orientation = "h",
         x = 0.3,
         y = -0.25
       ),
       
       uniformtext = list(
         minsize = 10,
         mode = "hide"
       )
     )
     
     # ----------------------------------------------------------
     # CONFIGURAÇÃO
     # ----------------------------------------------------------
     
     plotly::config(
       grafico,
       displayModeBar = TRUE,
       displaylogo = FALSE,
       responsive = TRUE
     )
     
   })
   
   
   
   # ============================================================
   # 8.4.7 TABELA — ACOMPANHAMENTO
   # ============================================================
   
   # ------------------------------------------------------------
   # FORMATAR PONTOS DE PRESENÇA
   # ------------------------------------------------------------
   
   formatar_pontos <- function(x) {
     
     ifelse(
       is.na(x) | x == "",
       '<span style="color: gray; font-size: 40px;">&#9679;</span>',
       
       ifelse(
         x == "Presente",
         '<span style="color: purple; font-size: 40px;">&#9679;</span>',
         '<span style="color: red; font-size: 40px;">&#9679;</span>'
       )
     )
   }
   
   
   # ------------------------------------------------------------
   # TABELA DE ACOMPANHAMENTO
   # ------------------------------------------------------------
   
   output$tabela_acompanhamento_pi <- renderDT({
     
     df <- dados_presencas_acomp()
     
     sessoes <- colunas_sessoes(df)
     
     colunas <- c(
       "Local",
       "Comunidade",
       "Facilitadores",
       "Nome_participante",
       # "Sexo",
       sessoes,
       "Total_Presencas",
       "Total_Faltas",
       "Estado"
     )
     
     df_tabela <- df %>%
       select(any_of(colunas))
     
     # Aplicar formatação aos pontos das sessões
     if (length(sessoes) > 0) {
       df_tabela <- df_tabela %>%
         mutate(
           across(
             all_of(sessoes),
             formatar_pontos
           )
         )
     }
     
     datatable(
       
       df_tabela,
       
       rownames = FALSE,
       filter = "top",
       
       escape = FALSE,
       
       extensions = c("Buttons"),
       
       options = list(
         
         pageLength = 15,
         lengthMenu = c(15, 25, 50, 100),
         
         scrollX = TRUE,
         
         dom = "Bfltip",
         
         buttons = c(
           "copy",
           "excel"
         ),
         
         language = list(
           
           search = tr("Pesquisar:"),
           
           lengthMenu = tr("Mostrar _MENU_ registos por página"),
           
           info = tr("A mostrar _START_ a _END_ de _TOTAL_ registos"),
           
           infoEmpty = tr("A mostrar 0 a 0 de 0 registos"),
           
           infoFiltered = tr("(filtrado de _MAX_ registos no total)"),
           
           zeroRecords = tr("Nenhum registo encontrado"),
           
           emptyTable = tr("Sem dados disponíveis"),
           
           paginate = list(
             previous = tr("Anterior"),
             `next` = tr("Seguinte"),
             first = tr("Primeiro"),
             last = tr("Último")
           )
         )
       )
     ) %>%
       
       # Colorir linhas conforme o estado
       formatStyle(
         
         "Estado",
         
         target = "row",
         
         backgroundColor = styleEqual(
           
           c(
             "Concluído",
             "Desistente",
             "Em acompanhamento"
           ),
           
           c(
             "#DDF3EF",
             "#FCE5DC",
             "#FFF3D1"
           )
         )
       )
   })
   
   
   
   # # ------------------------------------------------------------
   # # 8.4.8 DOWNLOAD — ACOMPANHAMENTO
   # # ------------------------------------------------------------
   # 
   # output$download_acompanhamento_pi <- downloadHandler(
   #   
   #   filename = function() {
   #     
   #     paste0(
   #       "Presencas_PI_Acompanhamento_",
   #       Sys.Date(),
   #       ".xlsx"
   #     )
   #   },
   #   
   #   content = function(file) {
   #     
   #     df <- dados_presencas_acomp()
   #     
   #     openxlsx::write.xlsx(
   #       df,
   #       file,
   #       overwrite = TRUE
   #     )
   #   })
   # 
   
   ########### BOTAO
   
   output$admin_ui <- renderUI({
     sidebarLayout(
       sidebarPanel(
         actionButton("botao_atualizar", "📥 Carregar/Actualizar Dados", class = "btn btn-warning")
       ),
       mainPanel(
         tags$h5("Clique no botão à esquerda para actualizar os dados do sistema."),
         verbatimTextOutput("status_atualizacao")
       )
     )
   })
   
   # Função principal de atualização
   atualiza_dados <- function() {
     tryCatch({
       # Autenticação com Zoho
       client_id <- Sys.getenv("CLIENT_ID")
       client_secret <- Sys.getenv("CLIENT_SECRET")
       refresh_token <- Sys.getenv("REFRESH_TOKEN")
       
       access_token <- RZohoCreator::refresh_access_token(
         client_id, client_secret, refresh_token
       )$access_token
       
       ## 1. Presenças Coletivas
       Presencas_colectivas <- RZohoCreator::get_records(
         "associacaomuva", "monitoria", "RAIZES_Report", access_token
       ) %>%
         data.frame()
       
       
       write_xlsx(Presencas_colectivas, "Presencas_colectivas.xlsx")
       
       # # ## 2. Presenças Individuais
       # Presencas_Individuais <- RZohoCreator::get_records(
       #   "associacaomuva", "monitoria", "Presen_as_Individuais_PAM_Report", access_token
       # ) %>%
       #   data.frame()
       # 
       # write_xlsx(Presencas_Individuais, "Presencas_Individuais.xlsx")
       # 
       # ## 3. Dados Financeiros
       # Financeiro_Report <- RZohoCreator::get_records(
       #   "associacaomuva", "app-empreendedorismo", "Dados_Financeiros_Report", access_token
       # )
       # 
       # write_xlsx(Financeiro_Report, "Financeiro_Report.xlsx")
       # 
       # # ## 4. Recursos Humanos
       # RH_Empreendedoras <- RZohoCreator::get_records(
       #   "associacaomuva", "app-empreendedorismo", "RH_Empreendedoras_Report", access_token
       # ) %>%
       #   data.frame()
       # 
       # 
       # write_xlsx(RH_Empreendedoras, "RH_Empreendedoras.xlsx")
       
       ## Retornar os objetos (opcional)
       return(list(
         # dados = dados,
         # Presencas_Individuais = Presencas_Individuais,
         Presencas_colectivas = Presencas_colectivas
         # RH_Empreendedoras = RH_Empreendedoras
       ))
     }, error = function(e) {
       message("Erro ao atualizar dados: ", e$message)
       return(NULL)
     })
   }
   #
   # # Evento ao clicar no botão
   dados_atualizados <- eventReactive(input$botao_atualizar, {
     # Criar log da ação
     log_entry <- data.frame(
       usuario = "admin",  # como não há mais login, colocar fixo
       acao = "Atualizou os dados",
       hora = format(Sys.time(), "%Y-%m-%d %H:%M:%S"),
       stringsAsFactors = FALSE
     )
     
     # Ler e combinar com logs antigos
     if (file.exists("log_acoes.xlsx")) {
       log_existente <- readxl::read_excel("log_acoes.xlsx")
       log_total <- dplyr::bind_rows(log_existente, log_entry)
     } else {
       log_total <- log_entry
     }
     
     # Salvar o novo log
     writexl::write_xlsx(log_total, path = "log_acoes.xlsx")
     
     # Rodar atualização
     atualiza_dados()
   })
   
   # Mensagem de status
   output$status_atualizacao <- renderText({
     if (input$botao_atualizar > 0) {
       if (!is.null(dados_atualizados())) {
         paste0(
           "✅ Dados actualizados com sucesso em ",
           format(Sys.time(), "%d/%m/%Y %H:%M:%S"),
           ". Por favor, actualize (refresh) a página no navegador para ver as mudanças."
         )
       } else {
         "⚠️ Erro ao actualizar os dados. Verifique o log."
       }
     } else {
       "⏳ Aguardando actualização..."
     }
   })
   
}

# ==========================================================
# RUN APP
# ==========================================================
shinyApp(ui, server)