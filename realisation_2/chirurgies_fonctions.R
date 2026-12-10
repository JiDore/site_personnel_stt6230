library(tidyverse)
library(gt)
library(scales)
library(testthat)

#importation fichier chirurgies
chirurgie <- read.csv("realisation_2/Chirurgie_ListeAttente.csv")

#ajouter une colonne avec l'année financière
chirurgie_avec_annee <- chirurgie |>
  mutate(Annee = paste0("20", substr(PeriodeAttente, 1, 2),
                        "-20", substr(PeriodeAttente, 3, 4)))

#creer tableau de correspondance des régions
regions <- tibble(
  Code_region = c(
    "RSS01", "RSS02", "RSS03", "RSS04",
    "RSS05", "RSS06", "RSS07", "RSS08",
    "RSS09", "RSS10", "RSS11", "RSS12",
    "RSS13", "RSS14", "RSS15", "RSS16"
  ),
  Nom_region = c(
    "Bas-Saint-Laurent",
    "Saguenay–Lac-Saint-Jean",
    "Capitale-Nationale",
    "Mauricie et Centre-du-Québec",
    "Estrie",
    "Montréal",
    "Outaouais",
    "Abitibi-Témiscamingue",
    "Côte-Nord",
    "Nord-du-Québec",
    "Gaspésie–Îles-de-la-Madeleine",
    "Chaudière-Appalaches",
    "Laval",
    "Lanaudière",
    "Laurentides",
    "Montérégie"
  )
)



#fonction pour créer les graphiques
# fonction qui créé le graphique colonnes des temps d'attente de chirurgie pour une région
# en argument on écrit le code de la région, comme ils sont écrits dans la base de données, par exemple "RSS01"
# en sortie on obtient le graphique
creer_graphique_chirurgies <- function(region) {
  
  if (!is.character(region)|| length(region) !=1 || is.na(region) || trimws(region) == "") {
    stop("Erreur: Argument doit être un code de région")
  }
  if (!region %in% regions$Code_region) {
    stop("Erreur : Ce code de région n'est pas dans les données.")
  }
  
  nom_region <- regions |>
    filter(Code_region == region) |>
    pull(Nom_region)
  
  resume_region <- chirurgie_avec_annee |>
    filter(Region == region) |>
    group_by(Annee, Delais_d.attente) |>
    summarise(
      Total_chirurgies = sum(Total, na.rm = TRUE),
      .groups = "drop")
  
  graphique <- resume_region |>
    ggplot(aes(
      x = Annee,
      y = Total_chirurgies,
      fill = Delais_d.attente
    )) +
    geom_col(
      position = "dodge",
      color = "honeydew4",
      linewidth = 0.25
    ) +
    coord_flip() +
    scale_y_continuous(labels = function(x) format(x,
                                                   scientific = FALSE,
                                                   big.mark = " ",
                                                   trim = TRUE)
    ) +
    scale_fill_manual(values = c(
      "0 à 6 mois" = "green3",
      "6 à 12 mois" = "yellow1",
      "Plus d'1 an" = "red3"
    )) +
    scale_x_discrete(
      limits = rev(unique(resume_region$Annee))
    ) +
    labs(
      title = "Nombre de chirurgies selon le temps d'attente",
      subtitle = paste("Région :", nom_region),
      x = "Année financière",
      y = "Nombre de chirurgies",
      fill = "Temps d'attente"
    ) +
    theme_bw() +
    theme(
      legend.background = element_rect(
        color = "honeydew4",
        fill = "white"
      )
    )
  
  return(graphique)
}

expect_error(creer_graphique_chirurgies("RSS17"))
expect_error(creer_graphique_chirurgies(NA))
expect_error(creer_graphique_chirurgies("    "))
expect_no_error(creer_graphique_chirurgies("RSS16"))


#production des graphiques
codes_regions <- c(
  "RSS01", "RSS02", "RSS03", "RSS04",
  "RSS05", "RSS06", "RSS07", "RSS08",
  "RSS09", "RSS10", "RSS11", "RSS12",
  "RSS13", "RSS14", "RSS15", "RSS16"
)

for (code_region in codes_regions) {
  
  nom_region <- regions |>
    filter(Code_region == code_region) |>
    pull(Nom_region)
  
  graphique_region <- creer_graphique_chirurgies(code_region)
  
  nom_fichier <- paste0(
    "fig_",
    gsub("[^[:alnum:]]+", "_", nom_region),
    ".png"
  )
  
  ggsave(
    plot = graphique_region,
    filename = file.path("docs/Figures/Chirurgies/Graphiques",
                         nom_fichier)
  )
}