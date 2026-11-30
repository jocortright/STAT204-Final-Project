library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Create frequency table for bar_chart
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

plot_data_bar <- function(data_frame)
{
  bar_plot <- data_frame %>%
    plot_data_bar_helper() %>%
    head(10) %>%
    ggplot(aes(x = fct_reorder(type_text_factor, successful))) +
    geom_col(aes(y = total, color = "Total Plays"), fill = "#121e4a") +
    geom_label(aes(y = total, label = total), color = "#121e4a", vjust = -0.5) +
    geom_col(aes(y = successful, color = "Successful Plays"), fill = "#960a5d") +
    geom_label(aes(y = successful, label = successful), color = "#960a5d", vjust = 0.5) +
    labs(title = "Total Number of Plays", x = "Play Type", y = "Frequency")
  
  ggsave("output/figures/Total_Number_of_Plays.png", plot = bar_plot, width = 16, height = 9, dpi = 300)
}

# Filter common plays
list_common_plays <- function(data_frame)
{
  common_plays <- data_frame %>%
    plot_data_bar_helper() %>%
    select(type_text_factor) %>%
    filter((type_text_factor != "Jump Shot") &
      (type_text_factor != "Free Throw - 1 of 2") &
      (type_text_factor != "Free Throw - 2 of 2")) %>%
    head(5)

  return(common_plays)
}

## Create frequency table for line plots
# Time elapsed
plot_data_line_time_helper <- function(data_frame)
{
  common_plays <- list_common_plays(data_frame)

  count_table <- data_frame %>%
    group_by(time_elapsed) %>%
    filter(type_text_factor %in% common_plays$type_text_factor) %>%
    count(type_text_factor)

  return(count_table)
}

plot_data_line_season_helper <- function(data_frame)
{
  common_plays <- list_common_plays(data_frame)

  total_num_plays <- data_frame %>%
    count(season)

  count_table <- data_frame %>%
    group_by(season) %>%
    filter(type_text_factor %in% common_plays$type_text_factor) %>%
    count(type_text_factor)

  merge_table <- count_table %>%
    left_join(total_num_plays, by = "season")
  
  merge_table$average <- (merge_table$n.x)/(merge_table$n.y)

  complete_table <- merge_table %>%
    select(-c(n.x, n.y))

  return(complete_table)
}

plot_data_line_time <- function(data_frame)
{
  line_plot <- data_frame %>%
    plot_data_line_time_helper() %>%
    ggplot(aes(x = time_elapsed, y = n, col = type_text_factor)) +
    geom_line(alpha = 0.4) +
    geom_vline(xintercept = c(720, 1320, 1920), linetype = "dashed", alpha = 0.25) +
    annotate(geom = "label", x = c(720, 1320, 1920), y = c(1250, 1250, 1250), label = c("t = 720", "t = 1320", "t = 1920")) +
    labs(title = "Plays by Time", x = "Time Elapsed", y = "Number of Plays") +
    scale_color_manual(values = c("#fc6882", "#960a5d", "#121e4a", "#157d7c", "#00a02e"))

  ggsave("output/figures/Plays_by_Time.png", plot = line_plot, width = 16, height = 9, dpi = 300)
}

plot_data_line_season <- function(data_frame)
{
  line_plot <- data_frame %>%
    plot_data_line_season_helper() %>%
    ggplot(aes(x = season, y = average, col = type_text_factor)) +
    geom_line(alpha = 0.8) +
    labs(title = "Plays by Season", x = "Season", y = "Frequency of Plays") +
    scale_color_manual(values = c("#fc6882", "#960a5d", "#121e4a", "#157d7c", "#00a02e"))

  ggsave("output/figures/Plays_by_Season.png", plot = line_plot, width = 16, height = 9, dpi = 300)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Plot data
# Bar chart
plot_data_bar(nba_pbp_clean)

# Time line plot
plot_data_line_time(nba_pbp_clean)

# Season line plot
plot_data_line_season(nba_pbp_clean)
