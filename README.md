# NBA Play and Team Statistics
## Dataset
### Link to dataset:

https://hoopr.sportsdataverse.org/

### Citation:

Saiem Gilani (2026). hoopR: Access Men's Basketball Play by Play Data. R package version 3.2.0. https://doi.org/10.32614/CRAN.package.hoopR

## Run Instrutions

If you cannot download data from github, run the following:
```
install.packages("hoopR")
library(hoopR)

## REPLACE 20XX WITH ANY YEAR FROM 2002-2026

nba_pbp_front_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
  filter(game_date <= quantile(game_date, probs = 1/3, type = 1, na.rm = TRUE))

nba_pbp_middle_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
  filter((game_date > quantile(game_date, probs = 1/3, type = 1, na.rm = TRUE)) & (game_date < quantile(game_date, probs = 2/3, type = 1, na.rm = TRUE)))

nba_pbp_back_third <- hoopR::load_nba_pbp(seasons = 20XX) %>%
  filter(game_date >= quantile(game_date, probs = 2/3, type = 1, na.rm = TRUE))

write.csv(nba_pbp_front_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_front_third.csv", row.names = FALSE)
write.csv(nba_pbp_middle_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_middle_third.csv", row.names = FALSE)
write.csv(nba_pbp_back_third, file = "data/nba_pbp_20XX_seasons/nba_pbp_20XX_seasons_back_third.csv", row.names = FALSE)

nba_tbox <- hoopR::load_nba_team_box(seasons = 2002:2026)
write.csv(nba_tbox, file = "data/nba_team_box.csv", row.names = FALSE)
```

(Note: You must download the team box csv and *at least* one play-by-play csv.)

## AI Use:

No AI was used in the making of this project.