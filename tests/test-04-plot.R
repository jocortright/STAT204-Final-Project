source("R/04-plot.R")

stopifnot(class(bar_plot$data) == c("tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(bar_plot$data, class)) == c("factor", "integer", "integer")),
  all(unname(map_chr(bar_plot$data, typeof)) == c("integer", "integer", "integer")))

stopifnot(class(time_line_plot$data) == c("grouped_df", "tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(time_line_plot$data, class)) == c("numeric", "factor", "integer", "integer")),
  all(unname(map_chr(time_line_plot$data, typeof)) == c("double", "integer", "integer", "integer")))

stopifnot(class(season_line_plot$data) == c("grouped_df", "tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(season_line_plot$data, class)) == c("integer", "factor", "numeric", "integer")),
  all(unname(map_chr(season_line_plot$data, typeof)) == c("integer", "integer", "double", "integer")))

stopifnot(class(box_plot$data) == c("tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(box_plot$data, class)) == c("factor", "numeric")),
  all(unname(map_chr(box_plot$data, typeof)) == c("integer", "double")))

stopifnot(class(field_goals$data) == c("tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(field_goals$data, class)) == c("integer", "numeric")),
  all(unname(map_chr(field_goals$data, typeof)) == c("integer", "double")))

stopifnot(class(three_points$data) == c("tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(three_points$data, class)) == c("integer", "numeric")),
  all(unname(map_chr(three_points$data, typeof)) == c("integer", "double")))

stopifnot(class(avg_points$data) == c("tbl_df", "tbl", "data.frame"),
  all(unname(map_chr(avg_points$data, class)) == c("integer", "numeric")),
  all(unname(map_chr(avg_points$data, typeof)) == c("integer", "double")))

stopifnot(class(res_vs_fit_plot_plays$data) == c("data.frame"),
  all(unname(map_chr(res_vs_fit_plot_plays$data, class)) == c("factor", "integer", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric")),
  all(unname(map_chr(res_vs_fit_plot_plays$data, typeof)) == c("integer", "integer", "double", "double", "double", "double", "double", "double", "double")))

stopifnot(class(res_vs_fit_plot_points$data) == c("data.frame"),
  all(unname(map_chr(res_vs_fit_plot_points$data, class)) == c("factor", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric", "numeric")),
  all(unname(map_chr(res_vs_fit_plot_points$data, typeof)) == c("integer", "double", "double", "double", "double", "double", "double", "double", "double", "double", "double")))

stopifnot(class(pred_plays_plot$data) == c("ggeffects", "data.frame"),
  all(unname(map_chr(pred_plays_plot$data, class)) == c("numeric", "numeric", "numeric", "numeric", "numeric", "factor")),
  all(unname(map_chr(pred_plays_plot$data, typeof)) == c("double", "double", "double", "double", "double", "integer")))

stopifnot(class(pred_points_plot$data) == c("ggeffects", "data.frame"),
  all(unname(map_chr(pred_points_plot$data, class)) == c("numeric", "numeric", "numeric", "numeric", "numeric", "factor")),
  all(unname(map_chr(pred_points_plot$data, typeof)) == c("double", "double", "double", "double", "double", "integer")))

cat("\n04-plot.R is working as intended.\n")