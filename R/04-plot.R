library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Create frequency table for bar_chart
# Data frame version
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


## Create line plot
# Data frame version
plot_data_line_helper_frame <- function(data_frame)
{
  count_table <- data_frame %>%
    group_by(time_elapsed) %>%
    count(type_text_factor)

  return(count_table)
}

# List version
plot_data_line_helper_list <- function(list)
{
  common_plays <- list %>%
    plot_data_bar_helper_list() %>%
    select(type_text_factor) %>%
    filter((type_text_factor != "Jump Shot") &
      (type_text_factor != "Free Throw - 1 of 2") &
      (type_text_factor != "Free Throw - 2 of 2")) %>%
    head(5)
    
  combined_frame <- list %>%
    map(plot_data_line_helper_frame) %>%
    bind_rows() %>%
    group_by(time_elapsed, type_text_factor) %>%
    filter(type_text_factor %in% common_plays$type_text_factor) %>%
    summarize(across(n, ~ sum(.x, na.rm = TRUE)), .groups = "drop_last")

  return(combined_frame)
}

plot_data_line <- function(list)
{
  line_plot <- list %>%
    plot_data_line_helper_list() %>%
    ggplot(aes(x = time_elapsed, y = n, col = type_text_factor)) +
    geom_line(alpha = 0.4) +
    geom_vline(xintercept = c(720, 1320, 1920), linetype = "dashed", alpha = 0.25) +
    annotate(geom = "label", x = c(720, 1320, 1920), y = c(1250, 1250, 1250), label = c("t = 720", "t = 1320", "t = 1920")) +
    labs(title = "Plays by Time", x = "Time Elapsed", y = "Number of Plays") +
    scale_color_manual(values = c("#fc6882", "#960a5d", "#121e4a", "#157d7c", "#00a02e"))

  ggsave("output/figures/Plays_by_Time.png", plot = line_plot, width = 16, height = 9, dpi = 300)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Plot data
# Bar chart
plot_data_bar(nba_pbp_clean)

# Line plot
plot_data_line(nba_pbp_clean)