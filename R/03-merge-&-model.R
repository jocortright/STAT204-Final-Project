library(tidyverse)
library(broom)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Merge frame
merge_frame <- function(list)
{
  data_frame <- list %>%
    bind_rows()

  common_plays <- data_frame %>%
    filter(scoring_play == TRUE) %>%
    count(type_text_factor) %>%
    arrange(desc(n)) %>%
    pull(type_text_factor) %>%
    head(10)

  data_frame_clean <- data_frame %>%
    filter(type_text_factor %in% common_plays)

  print(paste("Original row count:", nrow(data_frame)))
  print(paste("Cleaned row count:", nrow(data_frame_clean)))
  print(paste("Rows removed:", nrow(data_frame) - nrow(data_frame_clean)))

  top_five_plays <- common_plays %>%
    head(5)

  data_frame_clean$top_five_play <- (data_frame_clean$type_text_factor %in% top_five_plays)

  return(data_frame_clean)
}

team_season <- function(data_frame)
{
  season_table <- data_frame %>%
    group_by(abbreviation, season) %>%
    summarise(
      games_played = n(),

      total_points = sum(team_score, na.rm = TRUE),

      total_fg_made = sum(field_goals_made, na.rm = TRUE),
      total_fg_attempted = sum(field_goals_attempted, na.rm = TRUE),

      total_3pt_made = sum(three_point_field_goals_made, na.rm = TRUE),
      total_3pt_attempted = sum(three_point_field_goals_attempted, na.rm = TRUE),

      .groups = "drop"
    ) %>%
    mutate(
      average_points = total_points / games_played,
      
      field_goal_pct = total_fg_made / total_fg_attempted,
      
      three_point_pct = total_3pt_made / total_3pt_attempted
    )

  return(season_table)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Merge season list
nba_pbp_clean <- nba_seasons_clean %>%
  merge_frame()

nba_pbp_model_log_regress <- glm(top_five_play ~ season, data = nba_pbp_clean, family = binomial)
summary(nba_pbp_model_log_regress)

tidy(nba_pbp_model_log_regress, exponentiate = TRUE, conf.int = TRUE) %>%
  write.csv(file = "output/tables/TopFivePlay_Season_Odds_Table.csv", row.names = FALSE)

team_season_data <- team_season(nba_tbox_clean)

## Run if you need storage space
# rm(nba_seasons_clean)