library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Drop irrelevant rows
drop_season_irrelevant <- function(data_frame)
{
  data_frame_no_nas <- data_frame %>%
    drop_na()

  data_frame_rename <- data_frame_no_nas %>%
    mutate(type_text = ifelse(type_text == "Bad Pass\r\nTurnover", "Bad Pass; Turnover", type_text)) %>%
    mutate(type_text = ifelse(type_text == "Jumpball", "Jump Ball", type_text))
  
  # JUDGEMENT CALL: Drop all rows relating to fouls and game markers.
  data_frame_clean <- data_frame_rename %>%
    filter(shooting_play = TRUE) %>%
    filter(!grepl("Foul", type_text)) %>%
    filter(!grepl("Delay", type_text)) %>%
    filter(!grepl("Free Throw", type_text))

  cat("\n")
  print(paste("Original row count:", nrow(data_frame)))
  print(paste("Cleaned row count:", nrow(data_frame_clean)))
  print(paste("Rows removed:", nrow(data_frame) - nrow(data_frame_clean)))

  return(data_frame_clean)
}

## Change variable types
# Teams data frame
change_team_data_types <- function(data_frame)
{
  data_frame_no_nas <- data_frame %>%
    drop_na()

  data_frame_no_nas$TeamNameFull_factor <- factor(data_frame_no_nas$TeamNameFull)
  data_frame_no_nas$abbreviation_factor <- factor(data_frame_no_nas$abbreviation)
  data_frame_clean <- data_frame_no_nas %>%
    select(-c(TeamNameFull, abbreviation)) %>%
    rename(team_id = espn_team_id)

  print(paste("Original row count:", nrow(data_frame)))
  print(paste("Cleaned row count:", nrow(data_frame_clean)))
  print(paste("Rows removed:", nrow(data_frame) - nrow(data_frame_clean)))
  
  return(data_frame_clean)
}

# Season data frame
change_season_data_types <- function(data_frame)
{
  ## Number of seconds in game
  # Fun fact! After the 2019 season, the total time changes.
  # From what I understand, this was because only 42 of the minutes were televised.
  GAME_SECONDS <- ifelse(data_frame$season < 2020, 2520.0, 2880.0)

  # JUDGEMENT CALL: There is a single row with an outlier time value, likely because the game went overtime.
  # We set this to the maximum time of the season, since the players wouldn't know they're going overtime.
  data_frame <- data_frame %>%
    mutate(start_game_seconds_remaining = ifelse(start_game_seconds_remaining == 3000, GAME_SECONDS, start_game_seconds_remaining))

  data_frame$type_text_factor <- factor(data_frame$type_text)
  data_frame$time_elapsed <- (GAME_SECONDS - data_frame$start_game_seconds_remaining)
  data_frame_clean <- data_frame %>%
    select(-c(type_text, start_game_seconds_remaining, shooting_play))
  
  return(data_frame_clean)
}

## Clean data
# Teams data frame
clean_team_data <- function(data_frame)
{
  data_frame_clean <- data_frame %>%
    change_team_data_types()
  
  return(data_frame_clean)
}

# Season data frame
clean_season_data <- function(data_frame)
{
  data_frame_clean <- data_frame %>%
    drop_season_irrelevant() %>%
    change_season_data_types()
  
  return(data_frame_clean)
}

### CODE ----------------------------------------------------------------------------------------------------------
nba_seasons_clean <- map(nba_seasons, ~ clean_season_data(.x))
nba_teams_clean <- clean_team_data(nba_teams)

## Run if you need storage space
# rm(nba_seasons)
# rm(nba_teams)