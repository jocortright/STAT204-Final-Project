library(purrr)
library(readr)
library(dplyr)
library(tidyr)

### FUNCTIONS ---------------------------------------------------------------------------------------------------
# Drop irrelevant rows
drop_season_irrelevant <- function(data_frame) {
  data_frame_no_nas <- data_frame %>%
    drop_na()

  data_frame_clean <- data_frame_no_nas %>%
    filter(!grepl("End ", type_text, ignore.case = TRUE)) %>%
    filter(!grepl("Start", type_text, ignore.case = TRUE)) %>%
    filter(type_text != "Not Available")

  return(data_frame_clean)
}

# Change variable types
change_team_data_types <- function(data_frame) {
  data_frame_no_nas <- data_frame %>%
    drop_na()

  data_frame_no_nas$TeamNameFull_factor <- factor(data_frame_no_nas$TeamNameFull)
  data_frame_no_nas$abbreviation_factor <- factor(data_frame_no_nas$abbreviation)
  data_frame_clean <- data_frame_no_nas %>%
    select(-c(TeamNameFull, abbreviation)) %>%
    rename(team_id = espn_team_id)

  return(data_frame_clean)
}

change_season_data_types <- function(data_frame) {
  data_frame$type_text_factor <- factor(data_frame$type_text)
  data_frame_clean <- data_frame %>%
    select(-type_text)
  
  return(data_frame_clean)
}

# Clean data
clean_season_data <- function(data_frame) {
  data_frame_clean <- data_frame %>%
    drop_season_irrelevant() %>%
    change_season_data_types()
  
  return(data_frame_clean)
}

clean_team_data <- function(data_frame) {
  data_frame_clean <- data_frame %>%
    change_team_data_types()
  
  return(data_frame_clean)
}

clean_season_list <- function(list) {
  list_clean <- map(list, ~ clean_season_data(.x))
  
  return(list_clean)
}

### CODE --------------------------------------------------------------------------------------------------------
nba_seasons_clean <- clean_season_list(nba_seasons)
nba_teams_clean <- clean_team_data(nba_teams)

# Run if you need storage space
# rm(nba_seasons)

nba_pbp_clean <- map(nba_seasons_clean, ~ left_join(.x, nba_teams_clean, by = "team_id") %>%
  select(-team_id))