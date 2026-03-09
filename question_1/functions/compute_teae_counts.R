# compute_teae_counts.R - Question 1
# Builds the full row structure for the TEAE summary table.
# Depends on: format_cell (format_cell.R)

#' Compute TEAE subject counts across Any TEAE, SOC, and PT rows
#'
#' Builds the full row structure for the TEAE summary table:
#' \enumerate{
#'   \item A single "Any TEAE" summary row (all subjects with at least one TEAE).
#'   \item For each System Organ Class: one SOC-level row, followed by one row
#'     per Preferred Term within that SOC.
#' }
#' Each data cell contains a formatted \code{"n (x.x%)"} string. The
#' \code{row_type} column (\code{"any"}, \code{"soc"}, \code{"pt"}) is used
#' downstream for conditional styling in \code{build_teae_gt_table()}.
#'
#' @param adae_teae Data frame. Treatment-emergent AEs with an ACTARM column,
#'   as returned by \code{load_teae_data()}.
#' @param denominators List. Output of \code{compute_denominators()}.
#'
#' @return A data frame with columns: \code{label}, \code{row_type}, one column
#'   per ACTARM value (named and sanitised by \code{make.names()}), and
#'   \code{Total}.
compute_teae_counts <- function(adae_teae, denominators) {
  arm_names   <- denominators$by_arm$ACTARM
  arm_n       <- setNames(denominators$by_arm$n_total, arm_names)
  total_n     <- denominators$total

  # Inner helper: build one formatted data frame row for a given AE subset
  build_count_row <- function(ae_subset, row_label, row_type) {
    arm_cells <- sapply(arm_names, function(arm) {
      n_subjects <- length(unique(ae_subset$USUBJID[ae_subset$ACTARM == arm]))
      format_cell(n_subjects, arm_n[[arm]])
    })
    n_total_subjects <- length(unique(ae_subset$USUBJID))
    as.data.frame(
      c(
        list(label = row_label, row_type = row_type),
        as.list(arm_cells),
        list(Total = format_cell(n_total_subjects, total_n))
      ),
      stringsAsFactors = FALSE
    )
  }

  rows <- list()

  # Row 1: any subject with at least one TEAE
  rows[[1]] <- build_count_row(adae_teae, "Any Treatment-Emergent Adverse Event", "any")

  # Rows 2+: SOC header followed by PT rows, both sorted alphabetically
  soc_values <- sort(unique(adae_teae$AESOC[!is.na(adae_teae$AESOC)]))

  for (soc in soc_values) {
    soc_records <- adae_teae[!is.na(adae_teae$AESOC) & adae_teae$AESOC == soc, ]
    rows[[length(rows) + 1]] <- build_count_row(soc_records, soc, "soc")

    pt_values <- sort(unique(soc_records$AEDECOD[!is.na(soc_records$AEDECOD)]))
    for (pt in pt_values) {
      pt_records <- soc_records[!is.na(soc_records$AEDECOD) & soc_records$AEDECOD == pt, ]
      rows[[length(rows) + 1]] <- build_count_row(pt_records, pt, "pt")
    }
  }

  do.call(rbind, rows)
}
