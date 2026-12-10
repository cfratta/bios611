library(tidyverse)
library(zoo)
library(stringr)

d <- read_delim("~/work/final_project/source_data/incidents_metro.csv", delim=";")

#I double checked the time, and two things are fishy. First, the code for incident in minutes (categorical) isn't always accurate based on the start and end time of the incident. Secondly, there hours go until 29:00:00 which makes no sense. I looked at the original csv data and the ones with those hours have that weird ##:##:## format while other hours <23:59 are all ##:##. Because I can't explain those times, I removed all of them for the analysis.

d <- d |>
  filter(`Heure de l'incident` < hms::as_hms("23:59:00") & `Heure de reprise` < hms::as_hms("23:59:00"))

d <- d |> mutate(`Length of incident` = difftime(`Heure de reprise`, `Heure de l'incident`, units='mins'))
#  
# mutate(`Length of incident` = `Heure de reprise` - `Heure de l'incident`)

d$`Mois calendrier` <- factor(d$`Mois calendrier`)
levels(d$`Mois calendrier`) <- c('January', 'Febraury', 'March', 'April', 'May', 'June', 'July', 'August', 'September', 'October', 'November', 'December')

d$`Type d'incident` <- factor(d$`Type d'incident`)
levels(d$`Type d'incident`) <- c('Station', 'Train')

d <- d |>
  mutate(
    `Ligne - col`= case_when(
      str_detect(str_to_upper(Ligne), "^STATION |^STAT\\.") ~ "Ligne 1",
      str_detect(str_to_upper(Ligne), "^INTER\\.") ~ "Interstation / connection",
      str_detect(str_to_upper(Ligne), "^ARRIERE-GARE") ~ "Rear station",
      str_detect(str_to_upper(Ligne), "^GARAGE") ~ "Garage",
      str_detect(str_to_upper(Ligne), "^ATELIER") ~ "Workshop",
      str_detect(str_to_upper(Ligne), "^POSTE") ~ "Poste / technical equipment",
      str_detect(str_to_upper(Ligne), "^CENTRE|^CFSPI") ~ "Center / service",
      TRUE ~ "4-character codes"
    )
  )

d <- d |>
  mutate(
    ligne_cor = case_when(
      Ligne == "Ligne verte"  ~ "Ligne 1",
      Ligne == "Ligne orange" ~ "Ligne 2",
      Ligne == "Ligne jaune"  ~ "Ligne 4",
      Ligne == "Ligne bleue"  ~ "Ligne 5",
      
      Ligne %in% c("Ligne 4, 2, 1", "Ligne 2, 1, 4", "Ligne 4, 1, 2") ~ "Ligne 1, 2, 4",
      Ligne == "Ligne 2, 1, 5" ~ "Ligne 1, 2, 5",
      Ligne == "Ligne 4, 2"    ~ "Ligne 2, 4",
      Ligne == "Ligne 4, 1"    ~ "Ligne 1, 4",
      Ligne == "Ligne 2, 1"    ~ "Ligne 1, 2",
      Ligne %in% c("Ligne 5, 2", "5, 2") ~ "Ligne 2, 5",
      Ligne %in% c("Ligne 5, 1", "5, 1") ~ "Ligne 1, 5",
      
      TRUE ~ Ligne
    )
  )

d <- d |> mutate(`Month-Year` = as.yearmon(d$`Jour calendaire`))

d <- d |>
  mutate(
    `Code de lieu - cat`= case_when(
      str_detect(str_to_upper(`Code de lieu`), "^STATION |^STAT\\.") ~ "Station",
      str_detect(str_to_upper(`Code de lieu`), "^INTER\\.") ~ "Interstation / connection",
      str_detect(str_to_upper(`Code de lieu`), "^ARRIERE-GARE") ~ "Rear station",
      str_detect(str_to_upper(`Code de lieu`), "^GARAGE") ~ "Garage",
      str_detect(str_to_upper(`Code de lieu`), "^ATELIER") ~ "Workshop",
      str_detect(str_to_upper(`Code de lieu`), "^POSTE") ~ "Poste / technical equipment",
      str_detect(str_to_upper(`Code de lieu`), "^CENTRE|^CFSPI") ~ "Center / service",
      TRUE ~ "4-character codes"
    )
  )

write_csv(d, "~/work/final_project/derived_data/final_data_clean.csv")