library(tidyverse)

d <- read_csv("~/work/final_project/derived_data/final_data_clean.csv")

plot_data <- bind_rows(
  d |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "All cases"),
  
  d |>
    filter(`Cause primaire` == "Autres") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Other"),
  
  d |>
    filter(`Cause primaire` == "Clientèle") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Clientele"),
  
)

plot_data <- plot_data |> filter(grepl("2024", `Month-Year`))

ggplot(plot_data, aes(`Month-Year`, count, color = series, group = series)) +
  labs(title="Montreal Metro incidents over time", caption="Other and Clientele are the two most common incident causes") +
  xlab("Time (by Month-Year)") +
  ylab("Number of cases") +
  geom_line() +
  scale_y_continuous(expand = c(0, 0), limits = c(0, NA))

# Okay, so specifically June to November

plot_data <- d |>
  filter(between(`Jour calendaire`, as.Date('2024-01-01'), as.Date('2025-02-28')))

plot_data <- bind_rows(
  plot_data |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "All cases"),
  
  plot_data |>
    filter(`Cause primaire` == "Autres") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Other"),
  
  plot_data |>
    filter(`Cause primaire` == "Clientèle") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Clientele"),
  
  plot_data |>
    filter(`Cause primaire` == "Équipement et infrastructure") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Équipement et infrastructure"),
  
  plot_data |>
    filter(`Cause primaire` == "Exploitation trains") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Exploitation trains"),
  
  plot_data |>
    filter(`Cause primaire` == "Matériel roulant") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "Matériel roulant"),
  
  plot_data |>
    filter(`Cause primaire` == "#N/A") |>
    count(`Month-Year`, name = "count") |>
    mutate(series = "#N/A")
)

figure2 <- ggplot(plot_data, aes(`Month-Year`, count, color = series, group = series)) +
  labs(title="Montreal Metro incidents over time (January 2024 to February 2025)") +
  xlab("Time (by Month-Year)") +
  ylab("Number of cases") +
  geom_line() +
  scale_y_continuous(expand = c(0, 0), limits = c(0, NA))

ggsave("work/final_project/figures/figure2_month.png", figure2)