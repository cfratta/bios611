library(tidyverse)

d <- read_csv("~/work/final_project/derived_data/final_data_clean.csv")

plot_data <- d |>
  filter(ligne_cor != "02-avr") |>
  group_by(ligne_cor) |> 
  mutate(count_name_occurr = n())

figure4 <- ggplot(plot_data, aes(x=reorder(ligne_cor,-count_name_occurr))) +
  labs(title="Incidents per metro line") +
  xlab("Metro line") +
  theme(axis.text.x = element_text(angle=45, vjust=1, hjust=1)) +
  geom_bar()


ggsave("work/final_project/figures/figure4_incidents_ligne.png", figure4)