# summarize_ae_by_severity.R - Question 2
# Summarises unique subjects per System Organ Class and severity level.

library(dplyr)

#' Summarise unique subjects per System Organ Class and severity level
#'
#' Counts distinct subjects per AESOC / AESEV combination. To satisfy the
#' requirement that each subject is counted at most once per severity level
#' within each SOC, the data is deduplicated on USUBJID + AESOC + AESEV
#' before aggregation.
#'
#' AESOC levels are ordered by ascending total subject count so that the
#' highest-frequency SOC appears at the top of the horizontal bar chart.
#'
#' @param adae Data frame. ADAE dataset containing at minimum the columns
#'   \code{USUBJID}, \code{AESOC}, and \code{AESEV}.
#'
#' @return A data frame with columns:
#'   \describe{
#'     \item{AESOC}{Factor. System Organ Class, ordered by ascending total
#'       subject count.}
#'     \item{AESEV}{Factor. AE severity with levels MILD < MODERATE < SEVERE.}
#'     \item{n_subjects}{Integer. Unique subject count for this AESOC / AESEV
#'       combination.}
#'   }
summarize_ae_by_severity <- function(adae) {
  # Deduplicate: one record per subject per SOC per severity level
  deduped_ae <- adae |>
    filter(!is.na(AESOC), !is.na(AESEV)) |>
    distinct(USUBJID, AESOC, AESEV)

  # Derive SOC ordering by ascending total subject count
  soc_order <- deduped_ae |>
    group_by(AESOC) |>
    summarise(total_subjects = n(), .groups = "drop") |>
    arrange(total_subjects) |>
    pull(AESOC)

  deduped_ae |>
    group_by(AESOC, AESEV) |>
    summarise(n_subjects = n(), .groups = "drop") |>
    mutate(
      AESEV = factor(AESEV, levels = c("MILD", "MODERATE", "SEVERE")),
      AESOC = factor(AESOC, levels = soc_order)
    )
}
