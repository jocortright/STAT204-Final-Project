library(tidyverse)
library(ggeffects)
library(broom)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## For seasons
# Create frequency table for bar_chart
plot_data_bar_helper <- function(data_frame)
{
  total_table <- data_frame %>%
    count(type_text_factor) %>%
    rename(total = n) %>%
    arrange(desc(total))

  successful_table <- data_frame %>%
    filter(scoring_play == TRUE) %>%
    count(type_text_factor) %>%
    rename(successful = n)

  count_table <- full_join(successful_table, total_table, by = "type_text_factor") %>%
    arrange(desc(successful))

  return(count_table)
}

## Create frequency table for line plots
# Time elapsed
plot_data_line_time_helper <- function(data_frame)
{
  common_plays <- data_frame %>%
    count(type_text_factor) %>%
    arrange(desc(n)) %>%
    pull(type_text_factor) %>%
    head(5)

  count_table <- data_frame %>%
    filter(type_text_factor %in% common_plays, type_text_factor != "Jump Shot") %>%
    group_by(time_elapsed) %>%
      count(type_text_factor)

  return(count_table)
}

  plot_data_line_season_helper <- function(data_frame)
{
  common_plays <- data_frame %>%
    count(type_text_factor) %>%
    arrange(desc(n)) %>%
    pull(type_text_factor) %>%
    head(5)
  
  total_num_plays <- data_frame %>%
    count(season)

  count_table <- data_frame %>%
    filter(type_text_factor %in% common_plays) %>%
    group_by(season) %>%
    count(type_text_factor)

  merge_table <- count_table %>%
    left_join(total_num_plays, by = "season")
  
  merge_table$average <- (merge_table$n.x)/(merge_table$n.y)

  complete_table <- merge_table %>%
    select(-c(n.x, n.y))

  return(complete_table)
}

plot_data_bar <- function(data_frame)
{
  bar_plot <- data_frame %>%
    plot_data_bar_helper() %>%
    head(6) %>%
    ggplot(aes(x = fct_reorder(type_text_factor, successful))) +
    geom_col(aes(y = total, color = "Total Plays"), fill = "#121e4a") +
    geom_label(aes(y = total, label = total), color = "#121e4a", vjust = 0) +
    geom_col(aes(y = successful, color = "Successful Plays"), fill = "#960a5d") +
    geom_label(aes(y = successful, label = successful), color = "#960a5d", vjust = 1) +
    labs(title = "NBA Total Number of Plays", x = "Play Type", y = "Frequency") +
    theme_bw()
    
  return(bar_plot)
}

plot_data_line_time <- function(data_frame)
{
  line_plot <- data_frame %>%
    plot_data_line_time_helper() %>%
    ggplot(aes(x = time_elapsed, y = n, col = type_text_factor)) +
    geom_line(alpha = 0.4) +
    geom_vline(xintercept = c(720, 1320, 1920), linetype = "dashed", alpha = 0.25) +
    annotate(geom = "label", x = c(720, 1320, 1920), y = c(1250, 1250, 1250), label = c("t = 720", "t = 1320", "t = 1920")) +
    labs(title = "NBA Plays by Time", x = "Time Elapsed (seconds)", y = "Frequency of Plays") +
    theme_bw() +
    scale_color_manual(values = c("#fc6882", "#960a5d", "#121e4a", "#157d7c"))

  return(line_plot)
}

plot_data_line_season <- function(data_frame)
{
  line_plot <- data_frame %>%
    plot_data_line_season_helper() %>%
    ggplot(aes(x = season, y = average, col = type_text_factor)) +
    geom_line(alpha = 0.8) +
    labs(title = "NBA Makeup of Plays by Season", x = "Season (Year)", y = "Frequency of Plays (%)") +
    theme_bw() +
    scale_color_manual(values = c("#fc6882", "#960a5d", "#121e4a", "#157d7c", "#00a02e"))
  
  return(line_plot)
}

plot_data_box <- function(data_frame)
{
  common_plays <- data_frame %>%
    count(type_text_factor) %>%
    arrange(desc(n)) %>%
    pull(type_text_factor) %>%
    head(6)

  data_frame %>%
    filter(type_text_factor %in% common_plays) %>%
    select(-c(scoring_play, season, top_five_play, abbreviation)) %>%
    ggplot(aes(x = type_text_factor, y = time_elapsed)) +
    geom_boxplot() +
    labs(title = "NBA Time Elapsed by Play Type", x = "Play Type", y = "Time Elapsed (seconds)") +
    theme_bw()
}

## For teams
data_fg_season <- function(data_frame)
{
  season_table <- data_frame %>%
    group_by(season) %>%
    summarise(
      average = weighted.mean(
        field_goal_pct,
        total_fg_attempted
      ),
      .groups = "drop"
    )

  return(season_table)
}

plot_fg_season <- function(data_frame)
{
  line_plot <- data_frame %>%
    data_fg_season() %>%
    ggplot(aes(x = season, y = average)) +
    geom_line(color = "#121e4a", linewidth = 1) +
    geom_point(color = "#960a5d") +
    scale_y_continuous(labels = scales::percent) +
    labs(
      title = "NBA Field Goal Percentage by Season",
      x = "Season",
      y = "Field Goal Percentage"
    ) +
    theme_minimal()

  return(line_plot)
}

data_3pt_season <- function(data_frame)
{
  season_table <- data_frame %>%
    group_by(season) %>%
    summarise(
      average = weighted.mean(
        three_point_pct,
        total_3pt_attempted
      ),
      .groups = "drop"
    )

  return(season_table)
}

plot_3pt_season <- function(data_frame)
{
  line_plot <- data_frame %>%
    data_3pt_season() %>%
    ggplot(aes(x = season, y = average)) +
    geom_line(color = "#960a5d", linewidth = 1) +
    geom_point(color = "#121e4a") +
    scale_y_continuous(labels = scales::percent) +
    labs(
      title = "NBA Three-Point Percentage by Season",
      x = "Season",
      y = "Three-Point Percentage"
    ) +
    theme_minimal()

  return(line_plot)
}

data_points_season <- function(data_frame)
{
  season_table <- data_frame %>%
    group_by(season) %>%
    summarise(
      average = weighted.mean(
        average_points,
        games_played
      ),
      .groups = "drop"
    )

  return(season_table)
}

plot_points_season <- function(data_frame)
{
  line_plot <- data_frame %>%
    data_points_season() %>%
    ggplot(aes(x = season, y = average)) +
    geom_line(color = "#157d7c", linewidth = 1) +
    geom_point(color = "#121e4a") +
    labs(
      title = "NBA Average Points per Game by Season",
      x = "Season",
      y = "Points per Game"
    ) +
    theme_minimal()

  return(line_plot)
}

plot_three_point_share <- function(data_frame)
{
  three_point_table <- data_frame %>%
    group_by(season) %>%
    summarise(
      total_3pt_attempted = sum(total_3pt_attempted),
      total_fg_attempted = sum(total_fg_attempted),
      .groups = "drop"
    ) %>%
    mutate(
      three_point_share = total_3pt_attempted / total_fg_attempted
    )

  three_point_plot <- three_point_table %>%
    ggplot(aes(x = season, y = three_point_share)) +
    geom_line(color = "#960a5d", linewidth = 1) +
    geom_point(color = "#121e4a", size = 2) +
    scale_y_continuous(labels = scales::percent) +
    labs(
      title = "Percentage of NBA Field Goal Attempts That Are Three-Pointers",
      x = "Season",
      y = "Percentage of Total Shot Attempts"
    ) +
    theme_minimal()

  return(three_point_plot)
}

## Logistic Regression plots
# Diagnostic plots
diagnostic_plot_plays <- function(model)
{
  augmented <- augment(model)

  res_vs_fit_plot <- ggplot(augmented, aes(x = .fitted, y = .resid)) +
    geom_point(alpha = 0.5) +
    geom_smooth(method = "gam") +
    geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
    labs(title = "Logistic Regression Residuals vs. Fitted Plot", x = "Fitted Values", y = "Residuals") +
    theme_bw()

  return(res_vs_fit_plot)
}

diagnostic_plot_points <- function(model)
{
  augmented <- augment(model)

  res_vs_fit_plot <- ggplot(augmented, aes(x = .fitted, y = .resid)) +
    geom_point(alpha = 0.5) +
    geom_smooth(method = "loess") +
    geom_hline(yintercept = 0, linetype = "dashed", color = "red") +
    labs(title = "Logistic Regression Residuals vs. Fitted Plot", x = "Fitted Values", y = "Residuals") +
    theme_bw()

  return(res_vs_fit_plot)
}

# Model plots
plot_log_regress_plays <- function(model)
{
  pred_plays <- ggpredict(model, terms = "season [all]")

  pred_plays_plot <- ggplot(pred_plays, aes(x = x, y = predicted)) +
    geom_line() +
    geom_ribbon(aes(ymin = conf.low, ymax = conf.high), fill = "#960a5d", alpha = 0.5) +
    labs(title = "Top 5 Play Predicted by Season and Time Elapsed", x = "Season", y = "Prediction") +
    geom_hline(yintercept = 0.5, linetype = "dashed", color = "blue") +
    theme_bw()
  
  return(pred_plays_plot)
}

plot_log_regress_points <- function(model)
{
  pred_points <- ggpredict(model, terms = "three_point_share [all]")

  pred_points_plot <- ggplot(pred_points, aes(x = x, y = predicted)) +
    geom_line() +
    geom_ribbon(aes(ymin = conf.low, ymax = conf.high), fill = "#121e4a", alpha = 0.5) +
    labs(title = "Above Average Score Predicted by 3PT Share, Field Goal %, 3PT %, and Season", x = "Three-point Shots (%)", y = "Prediction") +
    geom_hline(yintercept = 0.5, linetype = "dashed", color = "red") +
    theme_bw()
  
  return(pred_points_plot)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Plot season data
cat("\nPlotting Plays\n")

# Bar chart
bar_plot <- plot_data_bar(nba_pbp_clean)

# Time line plot
time_line_plot <- plot_data_line_time(nba_pbp_clean)

# Season line plot
season_line_plot <- plot_data_line_season(nba_pbp_clean)

# Box plot
box_plot <- plot_data_box(nba_pbp_clean)

# Save plots
cat("\nSaving Play Plots\n")
ggsave("output/figures/plays/Total_Number_of_Plays.png", plot = bar_plot, width = 16, height = 9, dpi = 600, scale = 0.6)
ggsave("output/figures/plays/Plays_by_Time.png", plot = time_line_plot, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/plays/Plays_by_Season.png", plot = season_line_plot, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/plays/Time_Elapsed_by_Play_Type.png", plot = box_plot, width = 16, height = 9, dpi = 600, scale = 0.5)

## Plot team data
cat("\nPlotting Points\n")

# Field goals
field_goals <- plot_fg_season(team_season_data)

# 3-pointers
three_points <- plot_3pt_season(team_season_data)

# Avg. points
avg_points <- plot_points_season(team_season_data)

# Three-point plot
three_point_share <- plot_three_point_share(team_season_data)

# Save plots
cat("\nSaving Point Plots\n")
ggsave("output/figures/points/FG_Percentage_by_Season.png", plot = field_goals, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/points/3PT_Percentage_by_Season.png", plot = three_points, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/points/Points_by_Season.png", plot = avg_points, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/points/3PT_Shot_Share.png", plot = three_point_share, width = 16, height = 9, dpi = 600, scale = 0.5)

## Logistic regression plots
cat("\nPlotting Regression\n")

# Diagnostic
res_vs_fit_plot_plays <- diagnostic_plot_plays(nba_pbp_model_log_regress)
res_vs_fit_plot_points <- diagnostic_plot_points(scoring_model_centered)

# Model
pred_plays_plot <- plot_log_regress_plays(nba_pbp_model_log_regress)
pred_points_plot <- plot_log_regress_points(scoring_model_centered)

# Save plots
cat("\nSaving Regression Plots\n")
ggsave("output/figures/models/diagnostic/Residuals_vs_Fitted_Plays.png", plot = res_vs_fit_plot_plays, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/models/diagnostic/Residuals_vs_Fitted_Points.png", plot = res_vs_fit_plot_points, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/models/plots/Logistic_Regression_Model_Plays.png", plot = pred_plays_plot, width = 16, height = 9, dpi = 600, scale = 0.5)
ggsave("output/figures/models/plots/Logistic_Regression_Model_Points.png", plot = pred_points_plot, width = 16, height = 9, dpi = 600, scale = 0.5)