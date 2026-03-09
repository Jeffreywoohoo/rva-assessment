# compute_denominators.R - Question 1
# Computes subject-count denominators from ADSL.

#' Compute subject-count denominators from ADSL
#'
#' Counts subjects per treatment arm (ACTARM) and overall. The full, unfiltered
#' ADSL is used so the denominator reflects all subjects in the study.
#'
#' @param adsl Data frame. Full ADSL dataset as returned by \code{load_teae_data()}.
#'
#' @return A named list with two elements:
#'   \describe{
#'     \item{by_arm}{Data frame with columns \code{ACTARM} (character) and
#'       \code{n_total} (integer). One row per treatment arm.}
#'     \item{total}{Integer. Overall subject count across all arms.}
#'   }
compute_denominators <- function(adsl) {
  arm_counts <- as.data.frame(
    table(ACTARM = adsl$ACTARM),
    stringsAsFactors = FALSE
  )
  names(arm_counts)[2] <- "n_total"

  list(by_arm = arm_counts, total = nrow(adsl))
}
