# main.R - Question 2: AE Severity Bar Chart
# Produces a publication-quality PNG stacked bar chart of AEs by SOC and severity.
#
# Output: output_data/q2_ae_severity_chart.png
# Run from: project root (open rva-assessment.Rproj first)

source("question_2/functions/load_ae_data.R")
source("question_2/functions/summarize_ae_by_severity.R")
source("question_2/functions/create_severity_chart.R")
source("question_2/functions/save_chart_png.R")

# -----------------------------------------------------------------------------
# Configuration
# -----------------------------------------------------------------------------

output_path <- file.path("output_data", "q2_ae_severity_chart.png")

# -----------------------------------------------------------------------------
# Pipeline
# -----------------------------------------------------------------------------

adae           <- load_ae_data()
ae_summary     <- summarize_ae_by_severity(adae)
severity_chart <- create_severity_chart(ae_summary)

save_chart_png(severity_chart, output_path)
