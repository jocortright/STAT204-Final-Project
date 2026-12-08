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

rm(plot_data_bar_helper,
  plot_data_bar,
  plot_data_line_time_helper,
  plot_data_line_time,
  plot_data_line_season_helper,
  plot_data_line_season,
  plot_data_box,
  data_fg_season,
  plot_fg_season,
  data_3pt_season,
  plot_3pt_season,
  data_points_season,
  plot_points_season,
  plot_three_point_share,
  plot_log_regress_plays,
  plot_log_regress_points,
  diagnostic_plot_plays,
  diagnostic_plot_points,
  bar_plot,
  time_line_plot,
  season_line_plot,
  box_plot,
  field_goals,
  three_points,
  avg_points,
  three_point_share,
  res_vs_fit_plot_plays,
  res_vs_fit_plot_points,
  pred_plays_plot,
  pred_points_plot)

stopifnot(ls() == c("nba_pbp_clean", "nba_pbp_model_log_regress", "scoring_model_centered", "team_season_data"))