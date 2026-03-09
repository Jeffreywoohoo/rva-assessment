# load_teae_data.R - Question 1
# Loads ADSL and ADAE from input_data/ for TEAE analysis.

#' Load ADSL and ADAE datasets for TEAE analysis
#'
#' Returns the full, unfiltered ADSL (used as the subject denominator) and ADAE
#' filtered to treatment-emergent AEs. ACTARM is already present in ADAE and is
#' used directly — no join with ADSL is required.
#'
#' @param teae_flag Character. Value of TRTEMFL identifying treatment-emergent
#'   adverse events. Default \code{"Y"}.
#'
#' @return A named list with two elements:
#'   \describe{
#'     \item{adsl}{Data frame. Full ADSL dataset (all subjects, no filters applied).}
#'     \item{adae_teae}{Data frame. ADAE records where TRTEMFL == \code{teae_flag}.}
#'   }
load_teae_data <- function(teae_flag = "Y") {
  adsl <- readRDS(file.path("input_data", "adsl.rds"))
  adae <- readRDS(file.path("input_data", "adae.rds"))

  # ACTARM is already present in adae — joining from adsl would create
  # ACTARM.x / ACTARM.y and break downstream column lookups.
  adae_teae <- adae[!is.na(adae$TRTEMFL) & adae$TRTEMFL == teae_flag, ]

  list(adsl = adsl, adae_teae = adae_teae)
}
