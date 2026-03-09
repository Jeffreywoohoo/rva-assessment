# summarize_ae_severity_filtered.R - Question 3
# Summarises unique subjects per AESOC and severity with an optional ACTARM filter.

library(dplyr)

#' Summarise unique subjects per AESOC and severity, with an optional ACTARM filter
#'
#' Counts distinct subjects per AESOC / AESEV combination after optionally
#' filtering to the specified treatment arms. Each subject is counted at most
#' once per severity level within each SOC.
#'
#' AESOC levels are ordered by ascending total subject count so the
#' highest-frequency SOC appears at the top of the chart.
#'
#' @param ae_data Data frame. Output of \code{load_shiny_data()}.
#' @param treatment_arms Character vector. ACTARM values to include. Pass
#'   \code{NULL} to include all treatment arms.
#'
#' @return A data frame with columns:
#'   \describe{
#'     \item{AESOC}{Factor. System Organ Class, ordered by ascending total
#'       subject count.}
#'     \item{AESEV}{Factor. AE severity with levels MILD < MODERATE < SEVERE.}
#'     \item{n_subjects}{Integer. Unique subject count for this AESOC / AESEV
#'       combination.}
#'   }
summarize_ae_severity_filtered <- function(ae_data, treatment_arms = NULL) {
  if (!is.null(treatment_arms)) {
    ae_data <- ae_data |> filter(ACTARM %in% treatment_arms)
  }

  # Deduplicate: one record per subject per SOC per severity level
  deduped_ae <- ae_data |>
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
