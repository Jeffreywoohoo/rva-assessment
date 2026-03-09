# build_teae_gt_table.R - Question 1
# Renders the TEAE counts data frame as a formatted gt table.

library(gt)

#' Build a formatted gt table from TEAE counts
#'
#' Applies clinical-report styling to the output of \code{compute_teae_counts()}:
#' \itemize{
#'   \item "Any TEAE" and SOC rows are displayed in bold.
#'   \item PT rows are indented with non-breaking spaces and rendered in grey.
#'   \item Column headers include the treatment arm name and N denominator.
#' }
#'
#' @param teae_counts Data frame. Output of \code{compute_teae_counts()}.
#' @param denominators List. Output of \code{compute_denominators()}.
#'
#' @return A \code{gt} table object ready for export via \code{save_table_html()}.
build_teae_gt_table <- function(teae_counts, denominators) {
  arm_names <- denominators$by_arm$ACTARM
  arm_n     <- setNames(denominators$by_arm$n_total, arm_names)
  total_n   <- denominators$total

  # Indent PT labels using non-breaking spaces (\u00a0) for visual hierarchy
  indented_labels <- ifelse(
    teae_counts$row_type == "pt",
    paste0("\u00a0\u00a0\u00a0\u00a0\u00a0\u00a0", teae_counts$label),
    teae_counts$label
  )

  display_data          <- teae_counts
  display_data$label    <- indented_labels
  display_data$row_type <- NULL

  # Column names in display_data use make.names() sanitisation (spaces -> dots).
  # Build the display label list using the same sanitised keys.
  arm_col_labels <- setNames(
    lapply(arm_names, function(arm) paste0(arm, "\n(N=", arm_n[[arm]], ")")),
    make.names(arm_names)
  )
  col_labels <- c(
    list(label = "System Organ Class / Preferred Term"),
    arm_col_labels,
    list(Total = paste0("Total\n(N=", total_n, ")"))
  )

  bold_row_indices <- which(teae_counts$row_type %in% c("any", "soc"))
  pt_row_indices   <- which(teae_counts$row_type == "pt")

  gt(display_data) |>
    tab_header(
      title    = md("**Treatment-Emergent Adverse Events**"),
      subtitle = "Safety Population \u2014 n (%)"
    ) |>
    cols_label(.list = col_labels) |>
    tab_style(
      style     = cell_text(weight = "bold"),
      locations = cells_body(rows = bold_row_indices)
    ) |>
    tab_style(
      style     = cell_text(color = "#555555"),
      locations = cells_body(columns = "label", rows = pt_row_indices)
    ) |>
    tab_options(
      table.font.size           = px(13),
      column_labels.font.weight = "bold",
      heading.align             = "left"
    )
}
