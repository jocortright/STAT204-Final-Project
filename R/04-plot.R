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
  count_list <- list %>%
    map(plot_data_bar_helper_frame)

  reduce_table <- count_list %>%
    bind_rows() %>%
    group_by(type_text_factor) %>%
    summarize(across(c(successful, total), ~ sum(.x, na.rm = TRUE))) %>%
    arrange(desc(successful))

  return(reduce_table)
}

### CODE ----------------------------------------------------------------------------------------------------------

## Plot data
# Bar chart

plot_data_bar_helper_list(nba_pbp_clean) %>%
  head(10) %>%
  ggplot(aes(x = fct_reorder(type_text_factor, successful))) +
  geom_col(aes(y = total, color = "Total Plays"), fill = "#121e4a") +
  geom_col(aes(y = successful, color = "Successful Plays"), fill = "#960a5d") +
  labs(title = "Total Number of Plays", x = "Play", y = "Frequency")