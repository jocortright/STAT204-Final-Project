source("R/functions.R")
library(readr)
library(dplyr)

# nba_pbp_front_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
#   filter(game_date <= quantile(game_date, probs = 1/3, type = 1, na.rm = TRUE))
#
# nba_pbp_middle_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
#   filter((game_date > quantile(game_date, probs = 1/3, type = 1, na.rm = TRUE)) & (game_date < quantile(game_date, probs = 2/3, type = 1, na.rm = TRUE)))
#
# nba_pbp_back_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
#   filter(game_date >= quantile(game_date, probs = 2/3, type = 1, na.rm = TRUE))
#
# write.csv(nba_pbp_front_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_front_third.csv", row.names = FALSE)
# write.csv(nba_pbp_middle_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_middle_third.csv", row.names = FALSE)
# write.csv(nba_pbp_back_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_back_third.csv", row.names = FALSE)

# Load a list containing all the season data frames
nba_seasons <- load_data("data")

# Load team ids/names
nba_teams <- read_csv("data/nba_teams.csv",
  show_col_types = FALSE,
  col_types = cols(
    TeamNameFull = col_character(),
    espn_team_id = col_integer(),
    abbreviation = col_character())) %>%
  select(TeamNameFull, espn_team_id, abbreviation)