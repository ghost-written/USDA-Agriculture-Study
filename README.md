# China Tariffs and U.S. Farm Income

MGT Project. A difference-in-differences (DID) analysis of whether China's July 2018 retaliatory tariffs on U.S. agricultural exports reduced farm incomes in soybean-dependent states.

- Treatment: China's retaliatory tariffs, effective July 6, 2018.
- Treated units: states heavily dependent on soybean cash receipts.
- Control units: states with low soybean dependence.
- Outcomes: net cash income, soybean cash receipts, and direct federal payments (including the Market Facilitation Program created in response to the tariffs).

## Data source

All data come from a single bulk file published by USDA ERS in the *Farm Income and Wealth Statistics* data product:

- Product page: <https://www.ers.usda.gov/data-products/farm-income-and-wealth-statistics/data-files-us-and-state-level-farm-income-and-wealth-statistics>
- File used: `february-5-2026-release.zip` &rarr; `FarmIncome_WealthStatisticsData_February2026.csv` (108 MB uncompressed, 460,534 rows, 1910&ndash;2026).

The proposal originally cited three separate ERS reports (IDs 4057, 4024, 4050). Those are three filtered views of the same bulk file; we use the bulk file directly. Each row's series membership is encoded in `artificialKey`:

| Proposal report | ID | `artificialKey` prefix |
|---|---|---|
| Cash receipts by commodity | 4057 | `CR` |
| Net cash income | 4024 | `FI` |
| Government payments by program | 4050 | `GP` |

The bulk file is not committed to the repo (108 MB). Run the download script below to fetch it.

## Setup

Prerequisites:

- **R 4.4 or later** &mdash; <https://cran.r-project.org/>
- **Quarto** &mdash; <https://quarto.org/docs/get-started/>
- R packages used by the notebook: `data.table`, `ggplot2`, `scales`, `knitr`, `here`, `rmarkdown`. Install once with:

  ```r
  install.packages(c("data.table", "ggplot2", "scales", "knitr", "here", "rmarkdown"))
  ```

The download script itself uses only base R, so it works before any packages are installed.

## Run

From the project root:

1. **Download the raw data** (one-time, ~5.5 MB zip &rarr; 108 MB CSV):

   ```sh
   Rscript scripts/download_data.R
   ```

   The script is idempotent &mdash; if `data/raw/FarmIncome_WealthStatisticsData_February2026.csv` already exists, it exits without doing anything. Delete the CSV to force a fresh download.

2. **Render the Section 1 notebook**:

   ```sh
   quarto render notebooks/01_describe_raw.qmd
   ```

   Output: `notebooks/01_describe_raw.html`.

## Repository structure

```
.
|-- Documents/                  -- Assignment PDFs (Proposal, Plan of Attack)
|-- data/
|   `-- raw/                    -- USDA bulk CSV lands here (gitignored)
|-- notebooks/
|   `-- 01_describe_raw.qmd     -- Section 1: Describe the Raw Data
|-- scripts/
|   `-- download_data.R         -- Reproducible data download
`-- README.md
```

## Notes

- Years 2025 and 2026 are USDA *forecast* (`F`) values and exist as US-aggregate rows only &mdash; no state breakdown. They are reported in Section 1 and will be excluded from the analysis sample in Section 2.
- The bulk file is republished by USDA roughly twice a year. The script pins the February 5, 2026 release for reproducibility. To switch to a later release, update `URL` in `scripts/download_data.R`.
