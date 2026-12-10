library(tidyverse)

d <- read_csv("~/work/final_project/derived_data/final_data_clean.csv")

d |> 
  group_by(`Month-Year`) |> 
  summarise(
    count = n()
  ) |> 
  ggplot(aes(`Month-Year`, count)) +
  labs(title="Number of incidents over time") +
  geom_line() +
  scale_y_continuous(expand = c(0, 0), limits = c(0, NA))

d |>
  filter(`Cause primaire` == "Autres") |> 
  group_by(`Month-Year`) |> 
  summarise(
    count = n()
  ) |> 
  ggplot(aes(`Month-Year`, count)) +
  labs(title="Number of incidents tagged as \"Other'' over time") +
  geom_line() +
  scale_y_continuous(expand = c(0, 0), limits = c(0, NA))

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
    mutate(series = "Clientele")
)

figure1 <- ggplot(plot_data, aes(`Month-Year`, count, color = series, group = series)) +
  labs(title="Montreal Metro incidents over time", caption="Other and Clientele are the two most common incident causes") +
  xlab("Time (by Month-Year)") +
  ylab("Number of cases") +
  geom_line() +
  scale_y_continuous(expand = c(0, 0), limits = c(0, NA))

ggsave("work/final_project/figures/figure1.png", figure1)
