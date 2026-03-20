ui <- dashboardPage(
  skin = "black",
  
  dashboardHeader(
    title = span(
      img(src = "logoara", style = "height: 40px; width: auto; margin-top: -5px; margin-right: 10px;"),
      strong("aramisauto", style = "color: white !important;")
    ),
    titleWidth = 241
  ),
  
  dashboardSidebar(
    width = 240,
    tags$div(
      style = "padding:20px 16px 8px; color:#7a8099; font-size:11px; letter-spacing:1px; text-transform:uppercase;",
      "Navigation"
    ),
    sidebarMenu(
      menuItem("Vue d'ensemble",    tabName = "overview",   icon = icon("chart-line"))
    ),
    tags$div(
      style = "padding: 20px 16px; color:#4a5070; font-size:10px; position:absolute; bottom:0;",
      "Datamining M1 — 2025/2026", br(),
      "5 661 clients · 4 217 commandes"
    )
  ),
  
  dashboardBody(
    # Custom CSS
    tags$head(tags$style(HTML("
      body, .wrapper { background-color: #ffffff !important; }
      .content-wrapper { background-color: #ffffff !important; }
      .main-sidebar { background-color: #003c57 !important; }
      .sidebar-menu > li > a { color: #ffffff !important; font-size: 13px; }
      .sidebar-menu > li.active > a,
      .sidebar-menu > li > a:hover { color: #e8b86d !important; background: #252a3d !important; }
      .skin-black .main-header .logo { background: #003c57 !important; border-bottom: 1px solid #2a3045 !important; }
      .skin-black .main-header .navbar { background: #ffffff !important; border-bottom: 1px solid #e0e4ef !important; }
      .skin-black .main-header .logo:hover { background: #252a3d !important; }
      .box { background: #ffffff !important; border: 1px solid #e0e4ef !important; border-radius: 12px !important;
             box-shadow: 0 2px 12px rgba(0,0,0,0.06) !important; }
      .box-header { border-bottom: 1px solid #e0e4ef !important; background: #ffffff !important; border-radius: 12px 12px 0 0 !important; }
      .box-title { color: #003c57 !important; font-size: 13px !important; font-weight: 600 !important; }
      .small-box { border-radius: 12px !important; box-shadow: 0 2px 10px rgba(0,0,0,0.08) !important; }
      .small-box h3 { font-size: 28px !important; }
      .small-box .icon { opacity: 0.2; }
      .nav-tabs-custom { background: #ffffff !important; border: 1px solid #e0e4ef !important; border-radius: 12px !important; }
      .nav-tabs-custom > .nav-tabs > li.active > a { border-top: 3px solid #e8b86d !important; color: #e8b86d !important; background: #ffffff !important; }
      .nav-tabs-custom > .nav-tabs > li > a { color: #ffffff !important; }
      .insight-box { background: #f0f2fa; border: 1px solid #e0e4ef; border-left: 3px solid #e8b86d;
                     border-radius: 8px; padding: 16px; margin-bottom: 12px; }
      .insight-box h4 { color: #ffffff; font-size: 11px; text-transform: uppercase; letter-spacing: 1px; margin-bottom: 8px; }
      .insight-box p { color: #003c57; font-size: 13px; line-height: 1.6; margin: 0; }
      .insight-box strong { color: #c8922a; }
      .insight-box.blue { border-left-color: #4a7fd4; } .insight-box.blue strong { color: #4a7fd4; }
      .insight-box.teal { border-left-color: #2ab896; } .insight-box.teal strong { color: #2ab896; }
      .insight-box.pink { border-left-color: #d44a7f; } .insight-box.pink strong { color: #d44a7f; }
      .reco-card { background: #ffffff; border: 1px solid #e0e4ef; border-radius: 12px; padding: 24px; margin-bottom: 16px;
                   box-shadow: 0 2px 12px rgba(0,0,0,0.05); }
      .reco-number { font-size: 48px; font-weight: 700; color: #dde0ee; line-height: 1; margin-bottom: 10px; }
      .reco-title { font-size: 15px; font-weight: 600; color: #003c57; margin-bottom: 8px; }
      .reco-body { font-size: 13px; color: #6b7080; line-height: 1.7; }
      .reco-tag { display: inline-block; margin-top: 12px; padding: 4px 12px; border-radius: 20px;
                  font-size: 11px; font-weight: 600; letter-spacing: 0.5px; text-transform: uppercase; }
      .tag-acq { background: rgba(232,184,109,0.15); color: #c8922a; }
      .tag-ret { background: rgba(74,127,212,0.12); color: #4a7fd4; }
      .tag-prod { background: rgba(42,184,150,0.12); color: #2ab896; }
      .tag-dig  { background: rgba(212,74,127,0.12); color: #d44a7f; }
      .dataTables_wrapper .dataTables_length, .dataTables_wrapper .dataTables_filter,
      .dataTables_wrapper .dataTables_info, .dataTables_wrapper .dataTables_processing,
      .dataTables_wrapper .dataTables_paginate { color: #6b7080 !important; }
      table.dataTable { background: #ffffff !important; color: #003c57 !important; }
      table.dataTable thead th { background: #ffffff !important; color: #ffffff !important; border-bottom: 1px solid #e0e4ef !important; }
      table.dataTable tbody tr:hover { background: #f0f2fa !important; }
      .section-header { margin-bottom: 24px; }
      .section-header h2 { color: #003c57; font-size: 22px; margin-bottom: 4px; }
      .section-header p  { color: #ffffff; font-size: 13px; margin: 0; }
    "))),
    tabItems(
      
      # ── OVERVIEW ──────────────────────────────────────────
      tabItem(tabName = "overview",
              div(class = "section-header",
                  h2("Vue d'ensemble"),
                  p("Indicateurs clés de performance — base clients Aramisauto")
              ),
              fluidRow(
                box(title = "Évolution des inscriptions",    width = 6, plotlyOutput("plot_reg_year",    height = "280px")),
                box(title = "Commandes par mois (2024)",     width = 6, plotlyOutput("plot_orders_month", height = "280px"))
              )
      )
    
  ) #tabItems
) #dashboardBody
)
shinyApp(ui = ui, server = server)

