<div align="center">

# 🇮🇳 India UPI Payments Intelligence

### Which app is winning UPI, where is India spending — and how fast will UPI grow?

![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Pandas](https://img.shields.io/badge/Pandas-150458?style=for-the-badge&logo=pandas&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-4479A1?style=for-the-badge&logo=mysql&logoColor=white)
![Power BI](https://img.shields.io/badge/Power_BI-F2C811?style=for-the-badge&logo=powerbi&logoColor=black)
![Statistics](https://img.shields.io/badge/Statistics-7C3AED?style=for-the-badge)
![Forecasting](https://img.shields.io/badge/Forecasting-FF2E9A?style=for-the-badge)

**End-to-end data analytics project** · Official NPCI monthly data · 2016–2026 · Refreshed monthly

[Portfolio](https://bucolic-bavarois-e06cf7.netlify.app) · [LinkedIn](https://www.linkedin.com/in/ambati-jagan2002) · [GitHub](https://github.com/Ambati4422)

</div>

---

## 📌 Executive Summary

UPI is India's default way to pay. In **November 2026** it processed **24.72 billion transactions worth ₹31.13 lakh crore** — up **20.8%** from a year earlier — across **763 live banks**. This project turns official NPCI monthly statistics into a decision-ready view of the ecosystem: how fast UPI is growing, which apps dominate, which states lead, what India actually pays for, and where transaction volume is heading over the next six months.

The analysis combines **128 months** of national history with app-wise, state-wise and merchant-category breakdowns, SQL analysis, correlation statistics and a transparent trend forecast — presented in a **5-page, 53-visual Power BI dashboard**.

## 🔑 Key Findings

| # | Finding | Evidence |
|---|---------|----------|
| 1 | UPI is still growing at scale | Nov 2026: **24.72 Bn** transactions, **+20.8% YoY**; record month Oct 2026: **25.47 Bn** |
| 2 | 2026 already beat all of 2025 | Jan–Nov 2026: **255.4 Bn** transactions vs **228.3 Bn** in full-year 2025 |
| 3 | Average payment keeps shrinking | Avg ticket **₹1,260** in Nov 2026, down from ~₹1,720 average in 2019 — small everyday payments drive growth |
| 4 | Two apps control the market | PhonePe **45.3%** + Google Pay **31.7%** = **77.0%** of reported app volume; Paytm third at **7.9%** |
| 5 | Challengers are growing fastest | Navi reached **5.5%** share (+123.7% YoY); WhatsApp +148.6%, BHIM +90.8% YoY |
| 6 | Premium users behave differently | CRED average ticket **₹4,223** vs Navi **₹516** — same rail, very different customer segments |
| 7 | Maharashtra leads named states | **2,530M** transactions (Oct 2026); Telangana **970M** with a high ₹1,519 average ticket |
| 8 | State data has a big blind spot | **44.4%** of volume is Unclassified — state shares must be read with care |
| 9 | Groceries are India's No.1 UPI category | **3,981M** grocery payments (avg ₹235), ahead of fast food and restaurants |
| 10 | Growth is forecast to continue | Linear trend: **25.59 Bn** (Dec 2026) → **27.50 Bn** (May 2027) |

Full answers with method and caveats: **[15 Business Questions & Answers](docs/business-questions-answers.md)**

## 📊 Dashboard — 5 Pages, 53 Visuals

### 1. UPI Growth Overview
KPI cards, monthly volume trend, yearly growth, average-ticket and YoY trends, banks-live growth.

![UPI Growth Overview](images/preview-v4-1-upi-growth-overview.png)

### 2. App Market Share
PhonePe vs Google Pay vs Paytm vs challengers — volume, share, value and average ticket by app.

![App Market Share](images/preview-v4-2-app-market-share.png)

### 3. States & Telangana
Top states, state share, Telangana (Hyderabad) trend and state table.

![States and Telangana](images/preview-v4-3-states-and-telangana.png)

### 4. What India Pays For
Merchant-category (MCC) leaders — groceries, fast food, restaurants, telecom, fuel and more.

![What India Pays For](images/preview-v4-4-what-india-pays-for.png)

### 5. Forecast & Future
6-month forecast, correlation insights, key findings, limitations and next steps.

![Forecast and Future](images/preview-v4-5-forecast-and-future.png)

> Preview images are renders from the project data. Open the PBIX in Power BI Desktop for the interactive version: [`powerbi/India_UPI_Payments_Intelligence_Dashboard_V4_Neat_Colourful.pbix`](powerbi/India_UPI_Payments_Intelligence_Dashboard_V4_Neat_Colourful.pbix). Select Period **2026-11** on the Apps and Spending pages and **2026-10** on the States page for the latest month.

## ❓ Business Questions Answered

1. How fast is UPI growing, and what was the record month?
2. Why is the average ticket size falling while volume rises?
3. Which app is winning, and how big is the PhonePe–Google Pay gap?
4. Which challenger apps are growing fastest?
5. Which states lead UPI usage, and where does Telangana stand?
6. What does India pay for most with UPI?
7. Where is UPI volume heading in the next six months?
8. What should a fintech company do next based on this data?

All 15 questions with numbers, interpretation and limitations: **[docs/business-questions-answers.md](docs/business-questions-answers.md)**

## 🗂️ Data Sources

| Dataset | Grain | Coverage | Rows |
|---------|-------|----------|------|
| UPI monthly product statistics | Month | Apr 2016 – Nov 2026 | 128 |
| UPI app-wise statistics | Month × App | Jan 2022 – Nov 2026 | 4,537 |
| UPI state-wise statistics | Month × State | Apr 2023 – Oct 2026 | 1,591 |
| UPI merchant category (MCC) | Month × Category | Jan 2022 – Nov 2026 | 1,829 |
| 6-month forecast (model output) | Month | Dec 2026 – May 2027 | 6 |

**Source:** National Payments Corporation of India (NPCI) monthly UPI statistics, accessed via the IndiaSets open-data API and used under **CC BY 4.0** with attribution to NPCI ([npci.org.in](https://www.npci.org.in)). Column definitions and KPI formulas: **[docs/data-dictionary.md](docs/data-dictionary.md)**

## 🛠️ Tools & Skills Demonstrated

| Skill | How it is used in this project |
|-------|-------------------------------|
| Python (Pandas, NumPy, Requests) | API data collection, cleaning, KPI engineering in 4 notebooks |
| SQL (SQLite) | Yearly growth, record months, market-share and ranking queries — see [`sql/analysis_queries.sql`](sql/analysis_queries.sql) |
| Statistics | Correlation analysis (banks-live vs volume **0.97**; volume vs avg ticket **−0.96**) |
| Forecasting | 6-month linear-trend forecast with stated limitations |
| Power BI (DAX, slicers) | 5-page, 53-visual interactive dashboard |
| Excel / Google Sheets | KPI checks and monthly refresh tracking |
| Business analysis | 15 interview-ready business questions with evidence and caveats |

## 🔄 Pipeline

```text
NPCI monthly statistics (via IndiaSets API)
        │
        ▼
Python notebooks — collect → clean → KPIs → charts
        │
        ├── SQL analysis (SQLite) + correlations + forecast
        │
        ▼
Cleaned CSVs (data/) ──► Power BI dashboard (5 pages)
        │
        ▼
Business Q&A + monthly refresh with new NPCI release
```

## 📁 Project Structure

```text
india-upi-payments-intelligence/
├── README.md
├── notebooks/
│   ├── 01_upi_monthly_growth.ipynb        # Load, clean, growth KPIs, chart
│   ├── 02_upi_app_market_share.ipynb      # App share, ticket, trend, growth
│   ├── 03_upi_states_and_spending.ipynb   # States, Telangana, MCC categories
│   └── 04_upi_sql_forecast.ipynb          # SQL, correlations, 6-month forecast
├── sql/
│   └── analysis_queries.sql               # 10 commented analysis queries
├── data/
│   ├── upi_monthly_cleaned.csv
│   ├── upi_apps_cleaned.csv
│   ├── upi_states_cleaned.csv
│   ├── upi_mcc_cleaned.csv
│   └── upi_forecast_6months.csv
├── powerbi/
│   ├── India_UPI_Payments_Intelligence_Dashboard_V4_Neat_Colourful.pbix
│   └── README.md                          # Pages, slicers, refresh guide
├── images/                                # Dashboard page previews
└── docs/
    ├── business-questions-answers.md      # 15 Q&A with evidence
    └── data-dictionary.md                 # Tables, columns, KPI formulas
```

## ▶️ How to Run

1. Open the notebooks in **Google Colab** or **Jupyter Notebook** — no API key or signup needed.
2. Run cells top to bottom in order: Notebook 1 → 2 → 3 → 4.
3. Each notebook downloads its cleaned CSV; Notebook 4 also produces the forecast CSV.
4. Open the PBIX in **Power BI Desktop** and refresh from the `data/` CSVs if needed.

## 🔁 Monthly Refresh

NPCI publishes new UPI statistics every month. To refresh this project:

1. Re-run Notebooks 1–4 — they always fetch the latest available month.
2. Replace the CSVs in `data/` with the newly downloaded files.
3. Open the PBIX → **Home → Refresh**, then set slicers to the new latest period.
4. Update the Key Findings table and business Q&A with the new numbers.

## ⚠️ Limitations — Read Before Quoting

- NPCI publishes app, state and merchant tables **separately** — there is no official app-by-state or category-by-state cross table, so this project never invents one.
- **44.4%** of state-wise volume is Unclassified; state rankings cover assigned payments only.
- App and MCC tables list **reported/top entries**; a missing app or category was not reported, which is not the same as zero.
- App market share here is share of **reported app volume**, which is close to but not identical to the national total.
- The forecast is a **linear trend** on Jan 2023–Nov 2026 data without seasonality or policy effects — a planning baseline, not a guarantee.
- Transaction counts are payment flows, not unique users.

## 👤 Author

**Jagan Ambati** — Data Analyst, Hyderabad, India

- 🌐 Portfolio: [bucolic-bavarois-e06cf7.netlify.app](https://bucolic-bavarois-e06cf7.netlify.app)
- 💼 LinkedIn: [linkedin.com/in/ambati-jagan2002](https://www.linkedin.com/in/ambati-jagan2002)
- 🐙 GitHub: [github.com/Ambati4422](https://github.com/Ambati4422)

---

<div align="center">

*Built with official NPCI data · Python · SQL · Statistics · Power BI*

</div>
