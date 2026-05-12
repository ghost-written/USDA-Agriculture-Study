#!/usr/bin/env Rscript
# Downloads the USDA ERS Farm Income and Wealth Statistics bulk CSV
# (February 5, 2026 release) into data/raw/.
#
# Run from the project root:
#     Rscript scripts/download_data.R
#
# Idempotent: skips the download if the CSV is already present.

URL     <- "https://www.ers.usda.gov/media/7007/february-5-2026-release.zip"
RAW_DIR <- "data/raw"
ZIP     <- file.path(RAW_DIR, "february-5-2026-release.zip")
CSV     <- file.path(RAW_DIR, "FarmIncome_WealthStatisticsData_February2026.csv")

if (!dir.exists(RAW_DIR)) {
  dir.create(RAW_DIR, recursive = TRUE)
}

if (file.exists(CSV)) {
  message("CSV already present at: ", CSV)
  message("Nothing to do. Delete the file and re-run to force a fresh download.")
  quit(status = 0)
}

message("Downloading ", URL)
download.file(URL, destfile = ZIP, mode = "wb")

message("Unzipping into ", RAW_DIR)
unzip(ZIP, exdir = RAW_DIR)

if (!file.exists(CSV)) {
  stop("Expected CSV not found after unzip: ", CSV)
}

csv_mb <- round(file.info(CSV)$size / 1024^2, 1)
message("Done. CSV located at: ", CSV, " (", csv_mb, " MB)")
