library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------

## [No functions needed.]

### CODE ----------------------------------------------------------------------------------------------------------
## Merge data
nba_pbp_clean <- map(nba_seasons_clean, ~ left_join(.x, nba_teams_clean, by = "team_id") %>%
  select(-team_id)) %>%
  bind_rows()

nba_pbp_model_season <- glm(scoring_play ~ season, data = nba_pbp_clean)
nba_pbp_model_team <- glm(scoring_play ~ abbreviation_factor, data = nba_pbp_clean)


## Run if you need storage space
# rm(nba_seasons_clean)
# rm(nba_teams_clean)