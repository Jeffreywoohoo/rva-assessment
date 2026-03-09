# main.R - Question 1: TEAE Summary Table
# Produces an HTML table of treatment-emergent AEs by SOC / PT and treatment arm.
#
# Output: output_data/q1_teae_table.html
# Run from: project root (open rva-assessment.Rproj first)

source("question_1/functions/load_teae_data.R")
source("question_1/functions/compute_denominators.R")
source("question_1/functions/format_cell.R")
source("question_1/functions/compute_teae_counts.R")
source("question_1/functions/build_teae_gt_table.R")
source("question_1/functions/save_table_html.R")

# -----------------------------------------------------------------------------
# Configuration
# -----------------------------------------------------------------------------

output_path <- file.path("output_data", "q1_teae_table.html")

# -----------------------------------------------------------------------------
# Pipeline
# -----------------------------------------------------------------------------

teae_data    <- load_teae_data()
denominators <- compute_denominators(teae_data$adsl)
teae_counts  <- compute_teae_counts(teae_data$adae_teae, denominators)
teae_table   <- build_teae_gt_table(teae_counts, denominators)

save_table_html(teae_table, output_path)
