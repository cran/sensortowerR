## ----setup, include=FALSE-----------------------------------------------------
knitr::opts_chunk$set(collapse = TRUE, comment = "#>")
library(sensortowerR)
library(dplyr)

## ----eval=FALSE---------------------------------------------------------------
# st_publishers("Supercell") |>
#   st_publisher_apps() |>
#   mutate(cohort = "Supercell portfolio") |>
#   st_metrics(date_from = "2026-01-01", date_to = "2026-03-31",
#              countries = "US", granularity = "monthly")

## ----eval=FALSE---------------------------------------------------------------
# st_apps("Clash of Clans") |>
#   st_app(target_os = "ios") |>
#   st_demographics(date_from = "2026-04-01", date_to = "2026-06-30")

## -----------------------------------------------------------------------------
tibble(app_id = character(), os = character(), cohort = character()) |>
  st_metrics(date_from = "2026-01-01", date_to = "2026-01-31")

## ----eval=FALSE---------------------------------------------------------------
# ids <- c("7012", "game_puzzle")
# days <- seq(as.Date("2026-01-04"), as.Date("2026-01-10"), by = "day")
# sales <- st_market_size(
#   min(days), max(days),
#   game_categories = ids, granularity = "daily", shape = "wide"
# )
# 
# expected <- tidyr::expand_grid(app_game_category = ids, date = days)
# keys <- c("app_game_category", "date")
# stopifnot(
#   nrow(sales) == nrow(expected),
#   nrow(anti_join(expected, sales, by = keys)) == 0L
# )
# 
# sales |>
#   summarise(
#     sales_usd = sum(revenue),
#     installs = sum(downloads),
#     .by = c(source, country, app_game_category)
#   ) |>
#   mutate(rpd = if_else(installs > 0, sales_usd / installs, NA_real_))

## ----eval=FALSE---------------------------------------------------------------
# st_market_usage(
#   "2026-01-01", "2026-03-31", os = "ios",
#   breakdown = "game_genre", countries = "US"
# ) |>
#   filter(metric == "total_time_spent")

