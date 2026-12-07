source("tests/test-01-load.R")

rm(load_csvs,
  load_data)

source("tests/test-02-clean.R")

rm(nba_seasons,
  nba_tbox,
  drop_season_irrelevant,
  change_team_data_types,
  change_season_data_types,
  clean_team_data,
  clean_season_data)

source("tests/test-03-merge-&-model.R")

rm(name_frame,
  nba_pbp_model_log_regress_season,
  nba_pbp_model_log_regress_time,
  nba_pbp_model_log_regress_season_time,
  nba_seasons_clean,
  nba_pbp_merged,
  scoring_model,
  scoring_model_no_fg,
  scoring_model_simple,
  nba_tbox_clean,
  glm_nba_pbp_table,
  glm_centered_scoring_table,
  merge_frame,
  team_season)

source("tests/test-04-plot.R")

rm(list = ls())