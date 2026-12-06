source("R/02-clean.R")

stopifnot(length(nba_seasons_clean) == 75,
  !some(nba_seasons_clean, is.null),
  every(nba_seasons_clean, is.data.frame))

stopifnot(nrow(nba_tbox) > nrow(nba_tbox_clean),
  all(unname(map_chr(nba_tbox_clean, class)) == c("integer", "integer", "integer", "Date", "integer", "integer", "numeric", "integer", "integer", "integer", "integer", "factor")),
  all(unname(map_chr(nba_tbox_clean, typeof)) == c("integer", "integer", "integer", "double", "integer", "integer", "double", "integer", "integer", "integer", "integer", "integer")))

cat("\n02-clean.R is working as intended.\n")