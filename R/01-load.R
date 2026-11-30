library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Load .csv files individually
load_csvs <- function(csv_path)
{
  print(paste("Loading file", csv_path))

  csv <- read_csv(csv_path,
    show_col_types = FALSE,
    col_types = cols(
      athlete_id_3 = col_integer(),
      athlete_name_3 = col_character(),
      type_text = col_character(),
      scoring_play = col_logical(),
      score_value = col_integer(),
      team_id = col_integer(),
      shooting_play = col_logical(),
      season = col_integer(),
      start_game_seconds_remaining = col_double(),
      game_play_number = col_integer()),
    na = "NA") %>%
    select(type_text, scoring_play, score_value, team_id, shooting_play, season, start_game_seconds_remaining)

  return(csv)
}

## Load data
load_data <- function(file_path)
{
  csv_paths <- list.files(file_path, pattern = "\\.csv$", full.names = TRUE, recursive = TRUE) %>%
    discard(~ grepl("nba_teams\\.csv$", .x))

  season_list <- csv_paths %>%
    set_names(basename) %>%
    map(load_csvs)

  return(season_list)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Load a list containing all the season data frames
nba_seasons <- load_data("data")

## Load team ids/names
nba_teams <- read_csv("data/nba_teams.csv",
  show_col_types = FALSE,
  col_types = cols(
    TeamNameFull = col_character(),
    espn_team_id = col_integer(),
    abbreviation = col_character())) %>%
  select(TeamNameFull, espn_team_id, abbreviation)