# STAT204-Final-Project
Final Project for STAT 204

If you cannot download data, run the following:
```
install.packages("hoopR")

nba_pbp_front_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
  filter(game_date <= quantile(game_date, probs = 1/3, type = 1, na.rm = TRUE))

nba_pbp_middle_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
  filter((game_date > quantile(game_date, probs = 1/3, type = 1, na.rm = TRUE)) & (game_date < quantile(game_date, probs = 2/3, type = 1, na.rm = TRUE)))

nba_pbp_back_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
  filter(game_date >= quantile(game_date, probs = 2/3, type = 1, na.rm = TRUE))

write.csv(nba_pbp_front_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_front_third.csv", row.names = FALSE)
write.csv(nba_pbp_middle_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_middle_third.csv", row.names = FALSE)
write.csv(nba_pbp_back_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_back_third.csv", row.names = FALSE)
```