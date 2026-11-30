library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------

## [No functions needed.]

### CODE ----------------------------------------------------------------------------------------------------------
## Merge data
nba_pbp_clean <- map(nba_seasons_clean, ~ left_join(.x, nba_teams_clean, by = "team_id") %>%
  select(-team_id)) %>%
  bind_rows()

common_plays <- nba_pbp_clean %>%
    filter(scoring_play == TRUE) %>%
    count(type_text_factor) %>%
    select(type_text_factor) %>%
    head(10)

nba_pbp_clean$top_ten_play <- (nba_pbp_clean$type_text_factor %in% common_plays$type_text_factor)

nba_pbp_model_season <- glm(top_ten_play ~ season, data = nba_pbp_clean)

## Run if you need storage space
# rm(nba_seasons_clean)
# rm(nba_teams_clean)