library(tidyverse)

### FUNCTIONS -----------------------------------------------------------------------------------------------------
## Merge frame
merge_frame <- function(list)
{
  data_frame <- list %>%
    bind_rows()

  common_plays <- data_frame %>%
    filter(scoring_play == TRUE) %>%
    count(type_text_factor) %>%
    arrange(desc(n)) %>%
    pull(type_text_factor) %>%
    head(10)

  data_frame_clean <- data_frame %>%
    filter(type_text_factor %in% common_plays)

  print(paste("Original row count:", nrow(data_frame)))
  print(paste("Cleaned row count:", nrow(data_frame_clean)))
  print(paste("Rows removed:", nrow(data_frame) - nrow(data_frame_clean)))

  top_five_plays <- common_plays %>%
    head(5)

  data_frame_clean$top_five_play <- (data_frame_clean$type_text_factor %in% top_five_plays)

  return(data_frame_clean)
}

### CODE ----------------------------------------------------------------------------------------------------------
## Merge season list
nba_pbp_clean <- nba_seasons_clean %>%
  merge_frame()

nba_pbp_model_log_regress <- glm(top_five_play ~ season, data = nba_pbp_clean, family = binomial)

## Run if you need storage space
# rm(nba_seasons_clean)