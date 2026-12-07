source("R/03-merge-&-model.R")

stopifnot(all(unname(map_chr(nba_pbp_merged, class)) == c("logical", "integer", "integer", "factor", "factor", "numeric")),
  all(unname(map_chr(nba_pbp_merged, typeof)) == c("logical", "integer", "integer", "integer", "integer", "double")),
  all(unname(map_chr(nba_pbp_clean, class)) == c("logical", "integer", "factor", "factor", "numeric", "factor")),
  all(unname(map_chr(nba_pbp_clean, typeof)) == c("logical", "integer", "integer", "integer", "double", "integer")),
  min(nba_pbp_clean$time_elapsed) >= 0)

stopifnot(nrow(nba_pbp_clean) == sum(map_int(nba_seasons_clean, nrow)))

stopifnot(AIC(nba_pbp_model_log_regress) == min(AIC(nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_season_time)$AIC),
  BIC(nba_pbp_model_log_regress) == min(BIC(nba_pbp_model_log_regress_season, nba_pbp_model_log_regress_time, nba_pbp_model_log_regress_season_time)$BIC))

stopifnot(all(unname(map_chr(team_season_data, class)) == c("factor", "integer", "integer", "integer", "integer", "integer", "integer", "integer", "numeric", "numeric", "numeric", "factor", "numeric", "numeric")),
  all(unname(map_chr(team_season_data, typeof)) == c("integer", "integer", "integer", "integer", "integer", "integer", "integer", "integer", "double", "double", "double", "integer", "double", "double")))

stopifnot(AIC(scoring_model_centered) == min(AIC(scoring_model, scoring_model_no_fg, scoring_model_simple, scoring_model_centered)$AIC),
  BIC(scoring_model_centered) == min(BIC(scoring_model, scoring_model_no_fg, scoring_model_simple, scoring_model_centered)$BIC))

cat("\n03-merge-&-model.R is working as intended.\n")