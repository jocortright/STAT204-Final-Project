library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Load .csv files individually
load_csvs <- function(csv_path)
{
  cat(paste("Loading file", csv_path), "\n")

  csv <- read_csv(csv_path,
    show_col_types = FALSE,
    col_types = cols(
      athlete_id_3 = col_integer(),
      athlete_name_3 = col_character(),
      type_text = col_character(),
      scoring_play = col_logical(),
      shooting_play = col_logical(),
      team_id = col_integer(),
      season = col_integer(),
      start_game_seconds_remaining = col_double()),
    na = "NA") %>%
    select(type_text, scoring_play, shooting_play, team_id, season, start_game_seconds_remaining)

  return(csv)
}

## Load data
load_data <- function(file_path)
{
  csv_paths <- list.files(file_path, pattern = "\\.csv$", full.names = TRUE, recursive = TRUE) %>%
    discard(~ grepl("nba_team_box\\.csv$", .x))

  season_list <- csv_paths %>%
    set_names(basename) %>%
    map(load_csvs)

  return(season_list)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Load a list containing all the season data frames
nba_seasons <- load_data("data")

## Load team ids/names
cat("Loading file data/raw/nba_team_box.csv\n")
nba_tbox <- read_csv("data/raw/nba_team_box.csv",
  show_col_types = FALSE,
  col_types = cols(
    game_id = col_integer(),
    season = col_integer(),
    season_type = col_integer(),
    game_date = col_date(),
    team_id = col_integer(),
    team_abbreviation = col_character(),
    team_score = col_integer(),
    field_goal_pct = col_double(),
    field_goals_made = col_integer(),
    field_goals_attempted = col_integer(),
    three_point_field_goals_made = col_integer(),
    three_point_field_goals_attempted = col_integer())) %>%
  select(
    game_id,
    season,
    season_type,
    game_date,
    team_id,
    team_abbreviation,
    team_score,
    field_goal_pct,
    field_goals_made,
    field_goals_attempted,
    three_point_field_goals_made,
    three_point_field_goals_attempted)