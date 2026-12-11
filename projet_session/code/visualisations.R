# Libraries
library(ggplot2)
library(dplyr)
library(tidyr)

#GRAPHIQUE PUBLICATIONS SCIENTIFIQUES
# Importation du jeu de données pour publications scientifiques en intelligence artificielle
publications <- read.csv(
  "projet_session/data/publications/annual-scholarly-publications-on-artificial-intelligence.csv"
)

# Selection des données pertinentes
publications_selection <- publications %>%
  filter(Entity %in% c("China", "United States")) %>%
  filter(Year >= 2016, Year <= 2024)

# Plot
graphique_publications <- publications_selection %>%
  ggplot(aes(x = Year,
             y = AI.scholarly.publications...Field..All / 1000,
             group = Entity,
             color = Entity,)) +
  geom_line(linewidth = 0.6) +
  geom_text(
  data = publications_selection %>% filter(Year == 2024),
  aes(label = ifelse(Entity == "China", "Chine", "États-Unis")),
  hjust = -0.1,
  size = 2.5,
  fontface = "bold"
  ) +
  scale_color_manual(
    values = c("China" = "#E69F00", "United States" = "#0072B2"),
    labels = c("China" = "Chine", "United States" = "États-Unis")) +
  scale_shape_manual(
  values = c("China" = 16, "United States" = 15),
  labels = c("China" = "Chine", "United States" = "États-Unis")
  ) +
  scale_x_continuous(breaks = seq(2016, 2024, by = 1),
    expand = expansion(mult = c(0.03, 0))) +
  coord_cartesian(clip = "off") +
  scale_y_continuous(
    limits = c(0, NA),
    breaks = seq(0, 120, by = 10)
  ) +
  labs(
    title = "Nombre annuel de publications scientifiques en intelligence artificielle",
    subtitle = "Chine et États-Unis, 2016–2024",
    x = "Année",
    y = "Publications (en milliers)",
    shape = "Pays",
    caption = "Source des données : Our World in Data.\nSource originale : Center for Security and Emerging Technology (2026)."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(size = 12, face = "bold", hjust = 0.5, margin = margin(b = 5)),
    plot.subtitle = element_text(size = 11, hjust = 0.5, margin = margin(b = 10)),
    axis.title.x = element_text(size = 11, face = "bold", margin = margin(t = 10)),
    axis.title.y = element_text(size = 11, face = "bold", margin = margin(r = 10)),
    axis.text = element_text(size = 10),
    legend.position = "none",
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_line(color = "gray90", linewidth = 0.3),
    panel.grid.major.y = element_line(color = "grey85", linewidth = 0.3),
    plot.caption = element_text(size = 8, color = "grey30", hjust = 0, margin = margin(t = 15)),
    aspect.ratio = 0.85,
    plot.margin = margin(t = 10, r = 65, b = 10, l = 10)
  )

# Voir le graphique
graphique_publications


#GRAPHIQUE INVESTISSEMENTS
# Importation du jeu de données pour investissements en intelligence artificielle
investissements <- read.csv(
  "projet_session/data/investissements/private-investment-in-artificial-intelligence.csv"
)

# Selection des données pertinentes
investissements_selection <- investissements %>%
  filter(Entity %in% c("China", "United States")) %>%
  filter(Year >= 2016, Year <= 2024)

# Plot
graphique_investissements <- investissements_selection %>%
  ggplot(aes(x = Year,
              y = Private.investment.in.AI.by.region / 1e9,
              group = Entity,
              color = Entity)) +
  geom_line(linewidth = 0.6) +
  geom_text(
    data = investissements_selection %>% filter(Year == 2024),
    aes(label = ifelse(Entity == "China", "Chine", "États-Unis")),
    hjust = -0.1,
    size = 2.5,
    fontface = "bold"
  ) +
  scale_color_manual(
    values = c("China" = "#E69F00", "United States" = "#0072B2"),
    labels = c("China" = "Chine", "United States" = "États-Unis")
  ) +
  scale_x_continuous(breaks = seq(2016, 2024, by = 1),
    expand = expansion(mult = c(0.03, 0))
  ) +
  coord_cartesian(clip = "off") +
  scale_y_continuous(
    limits = c(0, NA),
    breaks = seq(0, 100, by = 10)
  ) +
  labs(
    title = "Investissements privés annuels en intelligence artificielle",
    subtitle = "Chine et États-Unis, 2016–2024",
    x = "Année",
    y = "Investissements\n(en milliards de $ US constants de 2021)",
    caption = "Source des données : Our World in Data.\nSources originales : Quid via AI Index Report (2026); U.S. Bureau of Labor Statistics (2026)."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(size = 12, face = "bold", hjust = 0.5, margin = margin(b = 5)),
    plot.subtitle = element_text(size = 11, hjust = 0.5, margin = margin(b = 10)),
    axis.title.x = element_text(size = 11, face = "bold", margin = margin(t = 10)),
    axis.title.y = element_text(size = 11, face = "bold", margin = margin(r = 10)),
    axis.text = element_text(size = 10),
    legend.position = "none",
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_line(color = "gray90", linewidth = 0.3),
    panel.grid.major.y = element_line(color = "grey85", linewidth = 0.3),
    plot.caption = element_text(size = 8, color = "grey30", hjust = 0, margin = margin(t = 15)),
    aspect.ratio = 0.85,
    plot.margin = margin(t = 10, r = 65, b = 10, l = 10)
  )
  
# Voir le graphique
graphique_investissements


#GRAPHIQUE MODÈLES D'IA
# Importation du jeu de données pour modèles d'IA
modeles_ia <- read.csv(
  "projet_session/data/modeles_ia/AI Models public table.csv"
)

# Selection des variables pertinentes
modeles_ia_selection <- modeles_ia %>%
  select(Model, Publication.date, Country..of.organization.) %>%
  mutate(Year = as.integer(substr(Publication.date, 1, 4))) %>%
  separate_rows(Country..of.organization., sep = ",") %>%
  mutate(Country..of.organization. = trimws(Country..of.organization.)) %>%
  filter(Country..of.organization. %in% c("China", "United States of America")) %>%
  filter(Year >= 2016, Year <= 2024) %>%
  distinct(Model, Year, Country..of.organization.)

# Comptabilisation annuelle des modèles d'IA par pays
modeles_ia_annuels <- modeles_ia_selection %>%
  count(Year, Country..of.organization., name = "Nombre_modeles")

# Plot
graphique_modeles_ia <- modeles_ia_annuels %>%
  ggplot(aes(x = Year,
              y = Nombre_modeles,
              group = Country..of.organization.,
              color = Country..of.organization.)) +
  geom_line(linewidth = 0.6) +
  geom_text(
    data = modeles_ia_annuels %>% filter(Year == 2024),
    aes(label = ifelse(Country..of.organization. == "China", "Chine", "États-Unis")),
    hjust = -0.1,
    size = 2.5,
    fontface = "bold"
  ) +
  scale_color_manual(
    values = c("China" = "#E69F00", "United States of America" = "#0072B2"),
    labels = c("China" = "Chine", "United States of America" = "États-Unis")
  ) +
  scale_x_continuous(breaks = seq(2016, 2024, by = 1),
    expand = expansion(mult = c(0.03, 0))
  ) +
  coord_cartesian(clip = "off") +
  scale_y_continuous(
    limits = c(0, NA),
    breaks = seq(0, 400, by = 50)
  ) +
  labs(
    title = "Nombre annuel de modèles d'IA publiés et recensés par Epoch AI",
    subtitle = "Chine et États-Unis, 2016–2024",
    x = "Année",
    y = "Nombre de modèles d'IA",
    caption = "Source des données : Epoch AI (2026), All AI Models."
  ) +
  theme_minimal() +
  theme(
    plot.title = element_text(size = 12, face = "bold", hjust = 0.5, margin = margin(b = 5)),
    plot.subtitle = element_text(size = 11, hjust = 0.5, margin = margin(b = 10)),
    axis.title.x = element_text(size = 11, face = "bold", margin = margin(t = 10)),
    axis.title.y = element_text(size = 11, face = "bold", margin = margin(r = 10)),
    axis.text = element_text(size = 10),
    legend.position = "none",
    panel.grid.minor = element_blank(),
    panel.grid.major.x = element_line(color = "gray90", linewidth = 0.3),
    panel.grid.major.y = element_line(color = "grey85", linewidth = 0.3),
    plot.caption = element_text(size = 8, color = "grey30", hjust = 0, margin = margin(t = 15)),
    aspect.ratio = 0.85,
    plot.margin = margin(t = 10, r = 65, b = 10, l = 10)
  )

# Voir le graphique
graphique_modeles_ia
  
