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

# There's probably a better way to do this, but it would return one giant data frame.
nba_pbp_2002_seasons <- load_data("data/nba_pbp_2002_seasons")
nba_pbp_2003_seasons <- load_data("data/nba_pbp_2003_seasons")
nba_pbp_2004_seasons <- load_data("data/nba_pbp_2004_seasons")
nba_pbp_2005_seasons <- load_data("data/nba_pbp_2005_seasons")
nba_pbp_2006_seasons <- load_data("data/nba_pbp_2006_seasons")
nba_pbp_2007_seasons <- load_data("data/nba_pbp_2007_seasons")
nba_pbp_2008_seasons <- load_data("data/nba_pbp_2008_seasons")
nba_pbp_2009_seasons <- load_data("data/nba_pbp_2009_seasons")
nba_pbp_2010_seasons <- load_data("data/nba_pbp_2010_seasons")
nba_pbp_2011_seasons <- load_data("data/nba_pbp_2011_seasons")
nba_pbp_2012_seasons <- load_data("data/nba_pbp_2012_seasons")
nba_pbp_2013_seasons <- load_data("data/nba_pbp_2013_seasons")
nba_pbp_2014_seasons <- load_data("data/nba_pbp_2014_seasons")
nba_pbp_2015_seasons <- load_data("data/nba_pbp_2015_seasons")
nba_pbp_2016_seasons <- load_data("data/nba_pbp_2016_seasons")
nba_pbp_2017_seasons <- load_data("data/nba_pbp_2017_seasons")
nba_pbp_2018_seasons <- load_data("data/nba_pbp_2018_seasons")
nba_pbp_2019_seasons <- load_data("data/nba_pbp_2019_seasons")
nba_pbp_2020_seasons <- load_data("data/nba_pbp_2020_seasons")
nba_pbp_2021_seasons <- load_data("data/nba_pbp_2021_seasons")
nba_pbp_2022_seasons <- load_data("data/nba_pbp_2022_seasons")
nba_pbp_2023_seasons <- load_data("data/nba_pbp_2023_seasons")
nba_pbp_2024_seasons <- load_data("data/nba_pbp_2024_seasons")
nba_pbp_2025_seasons <- load_data("data/nba_pbp_2025_seasons")
nba_pbp_2026_seasons <- load_data("data/nba_pbp_2026_seasons")

# Load team ids/names
nba_teams <- read_csv("data/nba_teams.csv",
  show_col_types = FALSE,
  col_types = cols(
    TeamNameFull = col_character(),
    espn_team_id = col_integer(),
    abbreviation = col_character())) %>%
  select(TeamNameFull, espn_team_id, abbreviation)

# Load play ids/names
nba_play_types <- read_csv("data/nba_eventmsg_action_types - nba_api_eventtypes.csv",
  show_col_types = FALSE,
  col_types = cols(
    ...4 = col_character(),
    `Inits mod` = col_character(),
    `Inits mod 2` = col_character(),
    EVENTMSGACTIONTYPE = col_integer(),
    DESCRIPTION = col_character()),
  na = "NULL") %>%
  select(EVENTMSGACTIONTYPE, DESCRIPTION)