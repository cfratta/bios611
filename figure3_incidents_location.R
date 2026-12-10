library(tidyverse)

d <- read_csv("~/work/final_project/derived_data/final_data_clean.csv")


plot_data <- bind_rows(
  d |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "All locations"),
  
  d |>
    filter(`Code de lieu - cat` == "Station") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Station"),
  
  d |>
    filter(`Code de lieu - cat` == "Interstation / connection") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Interstation / connection"),  
  
  d |>
    filter(`Code de lieu - cat` == "Rear station") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Rear station"),
  
  d |>
    filter(`Code de lieu - cat` == "Garage") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Garage"),
  
  d |>
    filter(`Code de lieu - cat` == "Workshop") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Workshop"),
  
  d |>
    filter(`Code de lieu - cat` == "Poste / technical equipment") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Poste / technical equipment"),  
  
  d |>
    filter(`Code de lieu - cat` == "Center / service") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Center / service"),
  
  d |>
    filter(`Code de lieu - cat` == "4-character codes") |>
    count(`Month-Year`, name = "count") |>
    mutate(Location = "Four-character codes")
)

figure3 <- ggplot(plot_data, aes(`Month-Year`, count, color = Location, group = Location)) +
  labs(title="Montreal Metro incidents by location over time (January 2019 to October 2026)") +
  xlab("Time (by Month-Year)") +
  ylab("Number of cases") +
  geom_line() +
  scale_y_continuous(expand = c(0, 0), limits = c(0, NA))

ggsave("work/final_project/figures/figure3_incidents_location.png", figure3)