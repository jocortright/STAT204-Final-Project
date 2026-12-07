library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Drop irrelevant rows
drop_season_irrelevant <- function(data_frame, name)
{
  data_frame_no_nas <- data_frame %>%
    drop_na()

  data_frame_rename <- data_frame_no_nas %>%
    mutate(type_text = ifelse(type_text == "Bad Pass\r\nTurnover", "Bad Pass; Turnover", type_text)) %>%
    mutate(type_text = ifelse(type_text == "Jumpball", "Jump Ball", type_text))
  
  # JUDGEMENT CALL: Drop all rows relating to fouls and game markers.
  data_frame_clean <- data_frame_rename %>%
    filter(shooting_play = TRUE, !grepl("Foul", type_text), !grepl("Delay", type_text), !grepl("Free Throw", type_text))

  common_plays <- data_frame_clean %>%
    filter(scoring_play == TRUE) %>%
    count(type_text) %>%
    arrange(desc(n)) %>%
    pull(type_text) %>%
    head(10)

  data_frame_clean <- data_frame_clean %>%
    filter(type_text %in% common_plays)

  top_five_plays <- common_plays %>%
    head(5)

  data_frame_clean$top_five_play <- factor(data_frame_clean$type_text %in% top_five_plays)

  cat("\n", paste("Currently cleaning", name),
    "\n", paste("Original row count:", nrow(data_frame)),
    "\n", paste("Drop NA row count:", nrow(data_frame_no_nas)),
    "\n", paste("Cleaned row count:", nrow(data_frame_clean)),
    "\n", paste("Total rows removed:", nrow(data_frame) - nrow(data_frame_clean)), "\n")

  return(data_frame_clean)
}

## Change variable types
# Teams data frame
change_team_data_types <- function(data_frame)
{
  data_frame_no_nas <- data_frame %>%
    drop_na(team_id, team_score, field_goals_made, field_goals_attempted) %>%
    filter(season_type == 2, field_goals_attempted > 0) # only keeps regular season games with nonzero field goals

  data_frame_no_nas$abbreviation <- factor(data_frame_no_nas$team_abbreviation)
  data_frame_clean <- data_frame_no_nas %>%
    select(-team_abbreviation)

  cat("\n", "Currently cleaning nba_team_box.csv",
    "\n", paste("Original row count:", nrow(data_frame)),
    "\n", paste("Drop NA row count:", nrow(data_frame_no_nas)),
    "\n", paste("Cleaned row count:", nrow(data_frame_clean)),
    "\n", paste("Total rows removed:", nrow(data_frame) - nrow(data_frame_clean)), "\n")
  
  return(data_frame_clean)
}

# Season data frame
change_season_data_types <- function(data_frame)
{
  ## Number of seconds in game
  # Fun fact! After the 2019 season, the total time changes.
  # From what I understand, this was because only 42 of the minutes were televised before.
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
clean_season_data <- function(data_frame, name)
{
  data_frame_clean <- data_frame %>%
    drop_season_irrelevant(name) %>%
    change_season_data_types()
  
  return(data_frame_clean)
}

### CODE ----------------------------------------------------------------------------------------------------------
nba_seasons_clean <- imap(nba_seasons, ~ clean_season_data(.x, .y))
nba_tbox_clean <- clean_team_data(nba_tbox)