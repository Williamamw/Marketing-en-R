library(tidyverse)
library(dplyr)
library(scales)
library(DT)
library(plotly)

df_client <- read_csv("don/table_client.csv")
df_cmd_reprise <- read_csv("don/table_commande_reprise.csv")
df_financt <- read_csv("don/table_financement.csv")
df_nav_web <- read_csv("don/table_navigation_web.csv")
df_near_agency <- read_csv("don/table_nearest_agency.csv")
df_vehic <- read_csv("don/table_vehicule.csv")

df_client <- df_client[!duplicated(df_client),] |>
  mutate(
    ANNEE_CREATION = as.integer(format(DATE_CREATION, "%Y")),
    AGE            = 2024L - as.integer(YEAR_NAISSANCE),
    TRANCHE_AGE    = cut(AGE,
                         breaks = c(0, 25, 35, 45, 55, 65, 120),
                         labels = c("<25", "25-35", "35-45", "45-55", "55-65", "65+"),
                         right  = FALSE))

df <- df_client |>
  merge(df_cmd_reprise, by.x="ID_LEAD", by.y="LEAD_ID") |>
  mutate(DATE_PANIER = as.POSIXct(DATE_PANIER, format = "%Y-%m-%d %H:%M:%S"))

df_cmd <- df[df[["TYPE_PANIER"]]=="Commande",] |> 
  mutate(
    MOIS = format(DATE_PANIER, "%Y-%m"),
    TRANCHE_PRIX = cut(PRIX_VENTE_TTC_COM,
                       breaks = c(0, 10000, 15000, 20000, 25000, 30000, 40000, Inf),
                       labels = c("<10k","10-15k","15-20k","20-25k","25-30k","30-40k",">40k"),
                       right  = FALSE))

df_reprise <- df[df[["TYPE_PANIER"]]=="Reprise",]

df_cmd_vehic <- merge(df_cmd, df_vehic, by="VEHICULE_ID", how="left")

df_cmd_vehic_financt <- merge(df_cmd_vehic, df_financt, by.x=c("ID_LEAD", "VEHICULE_ID"), by.y=c("LEAD_ID", "VEHICULE_ID"), how="left")

df_master <- merge(df_cmd_vehic_financt, df_near_agency, by.x="CODE_POSTAL", by.y="ZIP_CODE", how="left")

server <- function(input, output, session) {
  bg    <- "#ffffff"
  paper <- "#ffffff"
  
  plotly_theme <- function(p) {
    p %>% layout(
      paper_bgcolor = paper,
      plot_bgcolor  = "#ffffff",
      font          = list(family = "DM Sans, sans-serif", color = "#6b7080"),
      xaxis         = list(gridcolor = "#e0e4ef", zerolinecolor = "#e0e4ef", tickfont = list(color = "#9aa0b8")),
      yaxis         = list(gridcolor = "#e0e4ef", zerolinecolor = "#e0e4ef", tickfont = list(color = "#9aa0b8")),
      legend        = list(font = list(color = "#6b7080")),
      margin        = list(l = 50, r = 20, t = 20, b = 50)
    ) %>% config(displayModeBar = FALSE)
  }
  
  # ── Overview ──
  output$plot_reg_year <- renderPlotly({
    evo_inscript <- df_client |> count(ANNEE_CREATION) |> filter(!is.na(ANNEE_CREATION))
    plot_ly(evo_inscript, x = ~ANNEE_CREATION, y = ~n, type = "bar",
            marker = list(color = ifelse(evo_inscript$ANNEE_CREATION == 2024, "#e8b86d", "#2a3045"),
                          line  = list(color = "transparent"))) |>
      layout(xaxis = list(title = ""), yaxis = list(title = "Nb clients"))
  })
  
  output$plot_orders_month <- renderPlotly({
    evo_cmd <- df_cmd |> count(MOIS) |> arrange(MOIS) |> filter(!is.na(MOIS))
    plot_ly(evo_cmd, x = ~MOIS, y = ~n, type = "scatter", mode = "lines+markers",
            line    = list(color = "#6de8b8", width = 2),
            marker  = list(color = "#6de8b8", size = 7),
            fill    = "tozeroy", fillcolor = "rgba(109,232,184,0.1)") |>
      layout(xaxis = list(title = ""), yaxis = list(title = "Commandes"))
  })
}

shinyApp(ui = ui, server = server)

