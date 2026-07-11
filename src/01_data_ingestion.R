# heart_failure_project/src/01_data_ingestion.R

source("src/00_utils.R")

cat("\n--- STARTING PHASE 1: DATA INGESTION ---\n")
data_url <- "https://archive.ics.uci.edu/static/public/519/heart+failure+clinical+records.zip"

temp <- tempfile()
download.file(data_url, temp, mode = "wb")
heart_data <- read_csv(unz(temp, "heart_failure_clinical_records_dataset.csv"), show_col_types = FALSE)
unlink(temp)

cat("--- DATASET SUCCESSFULLY LOADED FROM UCI REPOSITORY ---\n")
