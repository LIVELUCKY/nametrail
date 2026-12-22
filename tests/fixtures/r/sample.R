library(dplyr)

base_url <- "/api/v1/books"

fetch_books <- function(id) {
  filter(load_rows(id), active)
}

helper = function(x) dplyr::mutate(x)
