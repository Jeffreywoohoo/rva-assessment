# load_shiny_data.R - Question 3
# Loads ADAE records filtered to the safety population for the Shiny app.

library(dplyr)
library(here)

#' Load ADAE records for the Shiny app, filtered to the safety population
#'
#' Filters ADAE to treatment-emergent AEs (TRTEMFL == \code{teae_flag}) for
#' subjects in the safety population (SAFFL == \code{safety_flag} in ADSL).
#' ACTARM is already present in ADAE and is used directly as the treatment arm
#' identifier — no join with ADSL is required.
#'
#' @param safety_flag Character. Value of SAFFL identifying the safety
#'   population in ADSL. Default \code{"Y"}.
#' @param teae_flag Character. Value of TRTEMFL identifying treatment-emergent
#'   AEs in ADAE. Default \code{"Y"}.
#'
#' @return A data frame of ADAE records restricted to the safety population
#'   and treatment-emergent AEs.
load_shiny_data <- function(safety_flag = "Y", teae_flag = "Y") {
  safe_subject_ids <- readRDS(here("input_data", "adsl.rds")) |>
    filter(SAFFL == safety_flag) |>
    pull(USUBJID)

  readRDS(here("input_data", "adae.rds")) |>
    filter(!is.na(TRTEMFL), TRTEMFL == teae_flag, USUBJID %in% safe_subject_ids)
}
