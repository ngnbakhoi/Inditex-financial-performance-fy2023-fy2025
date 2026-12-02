# Inditex Group Financial Performance, FY2023-FY2025

Group-level financial analysis of Inditex using official company results reports. I collected the figures in Excel, loaded and queried them in PostgreSQL, reconciled the two, and presented the results in a Tableau dashboard.

**[View the interactive dashboard on Tableau Public](https://public.tableau.com/app/profile/ba.khoi.nguyen5771/viz/InditexGroupFInancialPerformanceFY2023-FY2025/InditexGroupFinancialPerformanceFY2023-FY2025)**

![Dashboard preview](06_Exports/Inditex_Dashboard_FY2023-FY2025.png)

## Key results (EUR millions)

| Metric | FY2023 | FY2024 | FY2025 |
|---|---|---|---|
| Net sales | 35,947 | 38,632 | 39,864 |
| EBIT | 6,809 | 7,554 | 7,997 |

- Sales grew about 7.5% in FY2024 and about 3.2% in FY2025, so growth slowed.
- EBIT grew faster than sales in both years (about 10.9% and 5.9%), which points to improving operating efficiency.
- Margins rose from FY2023 to FY2025: gross about +0.5 pp, EBIT about +1.1 pp, parent net about +0.6 pp. The changes are small, so I read them as stable, improving profitability and not a dramatic shift.
- The gap between EBIT margin and net margin (about 4.5 pp in FY2025) comes from items below EBIT, such as tax and financial items. I did not break this gap down.

## Workflow

1. **Source:** Collected net sales, gross profit, EBIT and parent net profit from official company results reports.
2. **Excel:** Structured the data, calculated growth and margins, and wrote an executive summary.
3. **PostgreSQL:** Created the table `inditex.annual_financials` and wrote margin and reconciliation queries.
4. **Reconcile:** Compared Excel and SQL results. They match, apart from gross profit differences of +1, -1 and 0 EUR m that come from rounding in the source.
5. **Tableau:** Built a dashboard of net sales, EBIT and margins.

## Scope and limitations

- Descriptive analysis only. It is not a forecast, a valuation or a causal study.
- Group-level figures only. It does not cover individual brands, regions, or online profitability.
- It does not explain why margins moved. That would need segment, pricing and cost data.
- Three years is a short window, so I do not claim a long-term trend.
- Figures are reported, rounded values. Margins I calculated may differ slightly from published ratios.

## Percentage points vs percent

A percentage point (pp) is the plain difference between two percentages. A percent change is a relative change. The EBIT margin rose from 18.94% to 20.06%, which is about +1.1 pp, or about +5.9% in relative terms. This README uses pp for margin changes and percent for growth in sales and EBIT.

## Glossary

- **Net sales:** revenue from selling goods, after returns and discounts.
- **Gross profit:** net sales minus cost of goods sold.
- **EBIT:** operating profit before interest and tax.
- **Parent net profit:** profit left for shareholders after interest, tax and minority interests.

## Files

| Path | Contents |
|---|---|
| `01_Source_Reports/Inditex_FY2023_Results.pdf` | Official FY2023 results report |
| `01_Source_Reports/Inditex_FY2024_Results.pdf` | Official FY2024 results report |
| `01_Source_Reports/Inditex_FY2025_Results.pdf` | Official FY2025 results report |
| `02_Excel/Inditex_Analysis_Working.xlsx` | Data, calculations, executive summary |
| `03_SQL/inditex_queries.sql` | PostgreSQL table, margin and reconciliation queries |
| `03_SQL/inditex_tableau_data.csv` | Data extract used as the source for the Tableau dashboard |
| `03_SQL/inditex_margins_4.csv` | Margin query output used for the Excel and SQL reconciliation |
| `04_Tableau/Inditex_Dashboard.twb` | Tableau workbook |
| `05_Project_Notes/Source_Log.md` | Source log and assumptions |
| `06_Exports/Inditex_Dashboard_FY2023-FY2025.png` | Dashboard image |

## Author

Ba Khoi Nguyen. Economics student, Concordia University. [LinkedIn](https://www.linkedin.com/in/ba-khoi-nguyen-13aa77225/)