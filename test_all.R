# test_all.R — Full test suite for all three questions
# Run from project root: Rscript test_all.R

pass <- 0
fail <- 0

check <- function(label, expr) {
  tryCatch({
    expr
    cat("[PASS]", label, "\n")
    pass <<- pass + 1
  }, error = function(e) {
    cat("[FAIL]", label, "->", conditionMessage(e), "\n")
    fail <<- fail + 1
  })
}

# -----------------------------------------------------------------------------
# Question 1
# -----------------------------------------------------------------------------
cat("\n=== Question 1: TEAE Table ===\n")

check("Q1 runs and produces HTML", {
  source("question_1/main/main.R")
  stopifnot(file.exists("output_data/q1_teae_table.html"))
})

# -----------------------------------------------------------------------------
# Question 2
# -----------------------------------------------------------------------------
cat("\n=== Question 2: AE Severity Chart ===\n")

check("Q2 runs and produces PNG", {
  source("question_2/main/main.R")
  stopifnot(file.exists("output_data/q2_ae_severity_chart.png"))
})

# -----------------------------------------------------------------------------
# Question 3: functions
# -----------------------------------------------------------------------------
cat("\n=== Question 3: Shiny Functions ===\n")

source("question_3/functions/load_shiny_data.R")
source("question_3/functions/read_ae_file.R")
source("question_3/functions/summarize_ae_severity_filtered.R")
source("question_3/functions/build_severity_plot.R")

check("Default data loads with correct columns", {
  ae_data <- load_shiny_data()
  stopifnot(nrow(ae_data) > 0)
  stopifnot(all(c("USUBJID", "AESOC", "AESEV", "ACTARM") %in% names(ae_data)))
})

check("Treatment arms extracted correctly", {
  ae_data <- load_shiny_data()
  arms <- sort(unique(ae_data$ACTARM))
  stopifnot(length(arms) >= 2)
  cat("   Arms found:", paste(arms, collapse = " | "), "\n")
})

check("Stacked chart renders without error", {
  ae_data  <- load_shiny_data()
  arms     <- sort(unique(ae_data$ACTARM))
  summary  <- summarize_ae_severity_filtered(ae_data, arms)
  p        <- build_severity_plot(summary, arms, "stacked")
  ggplot2::ggsave("output_data/test_stacked.png", p, width = 12, height = 8, dpi = 72)
  stopifnot(file.exists("output_data/test_stacked.png"))
  file.remove("output_data/test_stacked.png")
})

check("Grouped chart renders without error", {
  ae_data  <- load_shiny_data()
  arms     <- sort(unique(ae_data$ACTARM))
  summary  <- summarize_ae_severity_filtered(ae_data, arms)
  p        <- build_severity_plot(summary, arms, "grouped")
  ggplot2::ggsave("output_data/test_grouped.png", p, width = 12, height = 8, dpi = 72)
  stopifnot(file.exists("output_data/test_grouped.png"))
  file.remove("output_data/test_grouped.png")
})

check("Single arm filter works (Placebo only)", {
  ae_data <- load_shiny_data()
  summary <- summarize_ae_severity_filtered(ae_data, "Placebo")
  stopifnot(nrow(summary) > 0)
  cat("   Placebo summary rows:", nrow(summary), "\n")
})

check("File upload - valid CSV accepted", {
  ae_data <- load_shiny_data()
  write.csv(ae_data[1:100, ], "output_data/test_upload.csv", row.names = FALSE)
  uploaded <- read_ae_file("output_data/test_upload.csv", "test_upload.csv")
  stopifnot(nrow(uploaded) == 100)
  file.remove("output_data/test_upload.csv")
})

check("File upload - valid RDS accepted", {
  ae_data <- load_shiny_data()
  saveRDS(ae_data[1:100, ], "output_data/test_upload.rds")
  uploaded <- read_ae_file("output_data/test_upload.rds", "test_upload.rds")
  stopifnot(nrow(uploaded) == 100)
  file.remove("output_data/test_upload.rds")
})

check("File upload - missing columns triggers error", {
  bad_data <- data.frame(X = 1:5, Y = letters[1:5])
  write.csv(bad_data, "output_data/test_bad.csv", row.names = FALSE)
  result <- tryCatch(
    read_ae_file("output_data/test_bad.csv", "test_bad.csv"),
    error = function(e) "caught"
  )
  file.remove("output_data/test_bad.csv")
  stopifnot(result == "caught")
})

check("File upload - unsupported extension triggers error", {
  ae_data <- load_shiny_data()
  write.csv(ae_data[1:10, ], "output_data/test_bad.csv", row.names = FALSE)
  result <- tryCatch(
    read_ae_file("output_data/test_bad.csv", "file.txt"),
    error = function(e) "caught"
  )
  file.remove("output_data/test_bad.csv")
  stopifnot(result == "caught")
})

# -----------------------------------------------------------------------------
# Summary
# -----------------------------------------------------------------------------
cat("\n=============================\n")
cat(sprintf("Results: %d passed, %d failed\n", pass, fail))
cat("=============================\n")
if (fail > 0) quit(status = 1)
