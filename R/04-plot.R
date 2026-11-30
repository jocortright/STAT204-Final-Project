library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Create frequency table for bar_chart
# Data frame version
plot_data_bar_helper_frame <- function(data_frame)
{
  total_table <- data_frame %>%
    count(type_text_factor) %>%
    rename(total = n) %>%
    arrange(desc(total))

  successful_table <- data_frame %>%
    filter(scoring_play == TRUE) %>%
    count(type_text_factor) %>%
    rename(successful = n)

  count_table <- full_join(successful_table, total_table, by = "type_text_factor")

  return(count_table)
}

# List version
plot_data_bar_helper_list <- function(list)
{
  reduce_table <- list %>%
    map(plot_data_bar_helper_frame) %>%
    bind_rows() %>%
    group_by(type_text_factor) %>%
    summarize(across(c(successful, total), ~ sum(.x, na.rm = TRUE))) %>%
    arrange(desc(successful))

  return(reduce_table)
}

plot_data_bar <- function(list)
{
  bar_plot <- plot_data_bar_helper_list(list) %>%
    head(10) %>%
    ggplot(aes(x = fct_reorder(type_text_factor, successful))) +
    geom_col(aes(y = total, color = "Total Plays"), fill = "#121e4a") +
    geom_col(aes(y = successful, color = "Successful Plays"), fill = "#960a5d") +
    labs(title = "Total Number of Plays", x = "Play Type", y = "Frequency")
  
  ggsave("outputs/figures/Total_Number_of_Plays.png", plot = bar_plot, width = 16, height = 9, dpi = 300)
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
  reduce_table <- list %>%
    map(plot_data_line_helper_frame) %>%
    bind_rows() %>%
    summarize(n, ~ sum(.x, na.rm = TRUE)) %>%
    arrange(time_elapsed)

  return(reduce_table)
}

### CODE ----------------------------------------------------------------------------------------------------------

## Plot data
# Bar chart
# plot_data_bar(nba_pbp_clean)

# Line plot
plot_data_line_helper_list(nba_pbp_clean)