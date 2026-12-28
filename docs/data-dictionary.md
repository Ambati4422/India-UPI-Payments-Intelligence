# Data Dictionary — India UPI Payments Intelligence

**Source:** National Payments Corporation of India (NPCI) monthly UPI statistics, accessed via the IndiaSets open-data API, used under **CC BY 4.0** with attribution to NPCI (npci.org.in). `as_of_release` in each file records the source release date.

## 1. `upi_monthly_cleaned.csv` — 128 rows, Apr 2016–Nov 2026

| Column | Meaning |
|--------|---------|
| `period` | Month, `YYYY-MM` |
| `date` | First day of the month |
| `no_of_banks_live_on_upi` | Banks live on UPI that month |
| `volume_in_mn` | Transactions in millions |
| `value_in_cr` | Transaction value in ₹ crore |
| `volume_bn` | Transactions in billions (`volume_in_mn / 1000`) |
| `value_lakh_cr` | Value in ₹ lakh crore (`value_in_cr / 100000`) |
| `avg_ticket_rs` | Average payment value in ₹ |
| `mom_growth_pct` | Month-on-month volume growth % |
| `yoy_growth_pct` | Year-on-year volume growth % (vs same month last year) |
| `year` | Calendar year |

## 2. `upi_apps_cleaned.csv` — 4,537 rows, Jan 2022–Nov 2026

| Column | Meaning |
|--------|---------|
| `period`, `date`, `year` | Month identifiers |
| `application_name` | UPI app name as reported by NPCI (trailing `#` marks third-party apps in source) |
| `customer_initiated_transactions_volume_mn` / `_value_cr` | Customer-initiated (P2P/P2M) volume/value |
| `b_2_c_transactions_volume_mn` / `_value_cr` | Business-to-consumer volume/value |
| `b_2_b_transactions_volume_mn` / `_value_cr` | Business-to-business volume/value |
| `onus_transactions_volume_mn` / `_value_cr` | On-us (same-bank) volume/value |
| `total_volume_mn` | Total transactions in millions |
| `total_value_cr` | Total value in ₹ crore |

## 3. `upi_states_cleaned.csv` — 1,591 state-level rows, Apr 2023–Oct 2026

| Column | Meaning |
|--------|---------|
| `period`, `date`, `year` | Month identifiers |
| `state_union_territory` | State/UT name; includes `Unclassified` rows |
| `volume_in_mn` | Transactions in millions assigned to the state |
| `volume_contribution` | NPCI published % contribution to national volume |
| `value_in_cr` | Value in ₹ crore |
| `value_contribution` | NPCI published % contribution to national value |
| `district`, `level` | Geography level fields from source (`level = state` kept) |

## 4. `upi_mcc_cleaned.csv` — 1,829 rows, Jan 2022–Nov 2026

| Column | Meaning |
|--------|---------|
| `period`, `date`, `year` | Month identifiers |
| `type` | NPCI category grouping (e.g. High Transacting Categories) |
| `mcc` | Merchant Category Code |
| `description` | Merchant category description; includes `Total` and `Others` summary rows |
| `volume_in_mn` | Transactions in millions |
| `value_in_cr` | Value in ₹ crore |

## 5. `upi_forecast_6months.csv` — 6 rows, Dec 2026–May 2027

| Column | Meaning |
|--------|---------|
| `period` | Forecast month, `YYYY-MM` |
| `forecast_volume_bn` | Forecast transactions in billions (linear trend, Jan 2023–Nov 2026) |

## KPI Formulas

| KPI | Formula |
|-----|---------|
| Average ticket (₹) | `value_in_cr * 10 / volume_in_mn` |
| YoY growth % | `(volume / volume 12 months ago - 1) * 100` |
| MoM growth % | `(volume / previous month volume - 1) * 100` |
| App volume share % | `app total_volume_mn / sum of reported app volume that month * 100` |
| State contribution % | NPCI published `volume_contribution` (includes Unclassified in base) |
| Forecast | OLS linear regression of monthly volume on month index, Jan 2023 onwards |

## Cleaning Rules

- Numeric columns converted with errors coerced to null; rows without volume dropped where required.
- App names and MCC descriptions whitespace-normalised.
- State data filtered to `level = state`; Telangana name variants (`TELANGANA`, `TELANGANA Total`) treated as the same state in trend analysis.
- MCC `Total` and `Others` rows excluded from category rankings.
- No values imputed or invented; unclassified state volume is reported as-is.
