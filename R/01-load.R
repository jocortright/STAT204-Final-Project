library(dplyr)

nba_pbp <- hoopR::load_nba_pbp(seasons = 2003) %>%
  select(sequence_number, type_id, scoring_play, score_value, team_id, athlete_id_1, athlete_id_2, athlete_id_3, season, start_game_seconds_remaining)


write.csv(nba_pbp, file = "data/nba_pbp_2003_seasons.csv", row.names = FALSE)