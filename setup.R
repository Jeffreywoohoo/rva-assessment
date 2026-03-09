# setup.R
# Run this script once to install all packages required by this assessment.
# Usage: source("setup.R")

cran_packages <- c("gt", "ggplot2", "dplyr", "shiny")

cran_to_install <- cran_packages[!cran_packages %in% installed.packages()[, "Package"]]
if (length(cran_to_install) > 0) {
  install.packages(cran_to_install, repos = "https://cran.r-project.org")
}

# pharmaverseadam is hosted on the pharmaverse r-universe
if (!"pharmaverseadam" %in% installed.packages()[, "Package"]) {
  install.packages(
    "pharmaverseadam",
    repos = c("https://pharmaverse.r-universe.dev", "https://cran.r-project.org")
  )
}

message("All packages installed.")
