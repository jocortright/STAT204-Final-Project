source("R/03-merge-&-model.R")

stopifnot(all(unname(map_chr(nba_pbp_merged, class)) == c("logical", "integer", "integer", "factor", "numeric", "logical")),
  all(unname(map_chr(nba_pbp_merged, typeof)) == c("logical", "integer", "integer", "integer", "double", "logical")),
  all(unname(map_chr(nba_pbp_clean, class)) == c("logical", "integer", "factor", "numeric", "logical", "factor")),
  all(unname(map_chr(nba_pbp_clean, typeof)) == c("logical", "integer", "integer", "double", "logical", "integer")),
  min(nba_pbp_clean$time_elapsed) >= 0)

stopifnot(AIC(nba_pbp_model_log_regress) < min(AIC(nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_team)$AIC),
  AIC(nba_pbp_model_log_regress) == min(AIC(nba_pbp_model_log_regress, nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_team)$AIC),
  BIC(nba_pbp_model_log_regress) < min(BIC(nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_team)$BIC),
  BIC(nba_pbp_model_log_regress) == min(BIC(nba_pbp_model_log_regress, nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_team)$BIC))

stopifnot(all(unname(map_chr(team_season_data, class)) == c("factor", "integer", "integer", "integer", "integer", "integer", "integer", "integer", "numeric", "numeric", "numeric")),
  all(unname(map_chr(team_season_data, typeof)) == c("integer", "integer", "integer", "integer", "integer", "integer", "integer", "integer", "double", "double", "double")))

cat("03-merge-&-model.R is working as intended.\n")