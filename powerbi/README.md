# Power BI Dashboard — India UPI Payments Intelligence (V4 Neat Colourful)

**File:** `India_UPI_Payments_Intelligence_Dashboard_V4_Neat_Colourful.pbix`
**Pages:** 5 · **Visuals:** 53 · **Size:** 1920×1080 per page

## Pages

| Page | What it shows |
|------|---------------|
| 1. UPI Growth Overview | KPI cards, monthly/yearly volume, avg-ticket and YoY trends, banks-live |
| 2. App Market Share | App volume/share/value bars, share donut, app table |
| 3. States & Telangana | Top states, state share donut, Telangana trend, state table |
| 4. What India Pays For | Merchant-category bars, share donut, value bars, MCC table |
| 5. Forecast & Future | 6-month forecast, correlation cards, findings, limitations |

## Data Tables Loaded

`upi_monthly_cleaned`, `upi_apps_cleaned`, `upi_states_cleaned`, `upi_mcc_cleaned`, `upi_forecast_6months` — CSVs are in the repo `data/` folder.

## How to Use

1. Open the PBIX in **Power BI Desktop**.
2. On **App Market Share** and **What India Pays For**, set the Period slicer to **2026-11** (latest month).
3. On **States & Telangana**, set the Period slicer to **2026-10** (latest state month).
4. Bar/donut charts show all categories sorted descending; apply a Top-N filter in the Filters pane for a cleaner top-10 view if desired.

## Monthly Refresh

1. Re-run the 4 notebooks to download fresh CSVs with the new NPCI month.
2. Replace the files in `data/`.
3. In Power BI Desktop: **Home → Refresh** (repoint data source paths via Transform Data → Data Source Settings if the folder moved).
4. Update slicers to the new latest period.

## Notes

- Preview images in `../images/` are renders from the project data, not Power BI screenshots; PBIX solid colours approximate preview gradients.
- State data includes a large Unclassified segment (44.4% in Oct 2026) — see `../docs/business-questions-answers.md` Q11.
- Forecast is a linear trend without seasonality — see Q14.
