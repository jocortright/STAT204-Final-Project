source("R/01-load.R")

stopifnot(length(nba_seasons) == 75,
  !some(nba_seasons, is.null),
  every(nba_seasons, is.data.frame))

stopifnot(nrow(nba_tbox) == 64396,
  all(unname(map_chr(nba_tbox, class)) == c("integer", "integer", "integer", "Date", "integer", "character", "integer", "numeric", "integer", "integer", "integer", "integer")),
  all(unname(map_chr(nba_tbox, typeof)) == c("integer", "integer", "integer", "double", "integer", "character", "integer", "double", "integer", "integer", "integer", "integer")))

cat("\n01-load.R is working as intended.\n")