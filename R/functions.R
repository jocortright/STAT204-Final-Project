library(purrr)
library(readr)
library(dplyr)


### 01-load.R FUNCTIONS----------------------------------------------------------------------------------------
# Load .csv files individually
load_csvs <- function(csv_path) {
  csv <- read_csv(csv_path,
    show_col_types = FALSE,
    col_types = cols(
      athlete_id_3 = col_integer(),
      athlete_name_3 = col_character(),
      type_id = col_integer(),
      scoring_play = col_logical(),
      score_value = col_integer(),
      team_id = col_integer(),
      season = col_integer(),
      start_game_seconds_remaining = col_double(),
      game_play_number = col_integer()),
    na = "NA") %>%
    select(type_id, scoring_play, score_value, team_id, season, start_game_seconds_remaining, game_play_number)
  
  return(csv)
}

# Load data
load_data <- function(file_path) {
  csv_paths <- list.files(file_path, pattern = "\\.csv$", full.names = TRUE)
  
  season_table <- csv_paths %>%
    map(\(csv) {
      frame <- load_csvs(csv)
      return(frame)
    }) %>%
    list_rbind()

  return(season_table)
}

### 02-clean.R FUNCTIONS---------------------------------------------------------------------------------------
# Change variable types