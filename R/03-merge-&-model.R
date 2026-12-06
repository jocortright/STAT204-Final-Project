library(tidyverse)
library(gt)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Merge frame
merge_frame <- function(list)
{
  data_frame_merged <- list %>%
    bind_rows()

  cat("\nMerging season list\n", paste("Original row count:", sum(map_int(list, nrow))),
    "\n", paste("Cleaned row count:", nrow(data_frame_merged)),
    "\n", paste("Rows removed:", sum(map_int(list, nrow)) - nrow(data_frame_merged)), "\n")

  return(data_frame_merged)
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
## Run if you need storage space
# rm(nba_seasons)
# rm(nba_tbox)

## Merge season list
nba_pbp_merged <- nba_seasons_clean %>%
  merge_frame()

## Replace team_id with abbreviation
name_frame <- nba_tbox_clean %>%
  select(team_id, abbreviation) %>%
  filter(team_id != 3, team_id != 17, team_id != 25) %>%
  distinct()

nba_pbp_clean <- nba_pbp_merged %>%
  left_join(name_frame, by = "team_id") %>%
  mutate(abbreviation = ifelse(team_id == 3, ifelse(season > 2002, "NO", "CHA"),
      ifelse(team_id == 17, ifelse(season > 2012, "BKN", "NJ"),
        ifelse(team_id == 25, ifelse(season > 2008, "OKC", "SEA"), as.character(abbreviation))))) %>%
  select(-team_id)

nba_pbp_clean$abbreviation <- factor(nba_pbp_clean$abbreviation)

## Models
# These take a while to load. Just wait.
cat("\nModeling by season")
nba_pbp_model_log_regress_season <- glm(top_five_play ~ season, data = nba_pbp_clean, family = binomial)

cat("\nModeling by elapsed time")
nba_pbp_model_log_regress_time <- glm(top_five_play ~ time_elapsed, data = nba_pbp_clean, family = binomial)

cat("\nModeling by both season and elapsed time")
nba_pbp_model_log_regress_season_time <- glm(top_five_play ~ season * time_elapsed, data = nba_pbp_clean, family = binomial)

# Model details
cat("\n================================================== MODEL SUMMARIES ==================================================\n")
summary(nba_pbp_model_log_regress_season)
summary(nba_pbp_model_log_regress_time)
summary(nba_pbp_model_log_regress_season_time)

## Goodness of fit tests
# Showing all our potential models fit better than the null model, since the p-value is very small (< 0.05)
cat("\n================================================== GOODNESS OF FIT ==================================================\n")
anova(nba_pbp_model_log_regress_season, test = "Chisq")
anova(nba_pbp_model_log_regress_time, test = "Chisq")
anova(nba_pbp_model_log_regress_season_time, test = "Chisq")

# While AIC and BIC are high for all of these models, the lowest is our season predictor model. We should use this.
cat("\n=============================================== AIC & BIC COMPARISONS ===============================================\n")
AIC(nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_season_time)
BIC(nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_season_time)

nba_pbp_model_log_regress <- nba_pbp_model_log_regress_season_time

glm_nba_pbp_table <- summary(nba_pbp_model_log_regress)$coefficients %>%
  as.data.frame() %>%
  rownames_to_column(var = "Predictor") %>%
  as_tibble() %>%
  mutate() %>%
  gt() %>%
  tab_header(title = "Fitted Logistic Regression Model by Season and Time Elapsed") %>%
  fmt_number(columns = -Predictor, decimals = 10)

gtsave(glm_nba_pbp_table, file = "output/tables/Logistic_Regression_Table.html")

# Mutate team season data
team_season_data <- team_season(nba_tbox_clean)