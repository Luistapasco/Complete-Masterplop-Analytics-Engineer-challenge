# Masterplop – Analytics Engineer Challenge

## Project overview
This project analyzes Masterplop transaction data, prepares a clean analytical dataset, calculates business metrics, evaluates a cashback campaign scenario, and presents the results in Power BI.

## Technology stack
- Python and Jupyter for exploration, cleaning, and validation.
- DuckDB for local analytical storage and SQL execution.
- SQL for reusable business metric queries.
- Power BI for interactive reporting.

## Project structure
```text
Masterplop_Analytic_Engineer/
├── config/
│   └── database.py
├── data/
│   ├── db_transac.csv
│   ├── mcg_list.xlsx
│   └── Diccionario.xlsx
├── notebooks/
│   ├── 01_data_exploration.ipynb
│   ├── 02_data_cleaning.ipynb
│   ├── 03_business_metrics.ipynb
│   └── 04_cashback_analysis.ipynb
├── sql/
│   └── business metric queries (.sql)
├── outputs/
│   └── fact_transactions.csv
├── dashboard/
│   └── Masterplop_Dashboard.pbix
├── README.md
└── AI_LOG.md
```
Adjust the example file names above if your final local names differ.

## Data preparation and validation
The transaction source contains approximately **2.4 million records**.

The preparation process includes:
- Standardizing product type variants (`credit` / `credito` and `debit` / `debito`) into canonical `Credit` and `Debit` values.
- Parsing purchase dates into a consistent date field.
- Checking null values and exact duplicate records.
- Enriching transactions with the MCG reference using a left join.
- Retaining unmatched MCG records as `Unmapped` rather than dropping them.

The MCG lookup matched approximately **99.5%** of transactions: 2,388,000 matched out of 2,400,000. The remaining 12,000 transactions were retained as `Unmapped`.

The cleaned transaction dataset is exported to `outputs/fact_transactions.csv` for Power BI.

## Business metrics and findings

### 1. Transaction volume
Distinct cards by product type and quarter:

| Period | Credit | Debit |
|---|---:|---:|
| Q1 2024 | 46,747 | 8,224 |
| Q2 2024 | 51,037 | 8,960 |

A card active in both quarters is counted once in each quarter.

### 2. Quarterly ticket per credit card
For each quarter, transaction amounts are first summed per credit card; the resulting card-level totals are then averaged.

| Period | Average quarterly spending per credit card |
|---|---:|
| Q1 2024 | 32,294.04 |
| Q2 2024 | 50,193.78 |

### 3. Regional ticket
Average credit-card transaction amount by product (`P1`–`P5`) and card country for the South American countries present in the analyzed results.

Country labels were standardized in Power BI to consolidate variants such as `Brazil` / `Brasil` and `Peru` / `Perú`.

**Currency limitation:** the source does not establish that amounts across countries share the same currency or exchange-rate basis. Regional comparisons should be interpreted as recorded average amounts, not as directly comparable purchasing power or USD values.

### 4. Top merchant categories
Top categories by share of total spending:

| Merchant category | Spending share |
|---|---:|
| Groceries and Supermarkets | 22.16% |
| Restaurants and Dining | 17.12% |
| Entertainment | 13.40% |
| Travel and Transportation | 10.34% |
| Clothing and Accessories | 8.11% |
| Electronics and Appliances | 6.33% |
| Health and Wellness | 4.93% |
| Home Improvement | 3.82% |
| Automotive | 2.97% |
| Education and Books | 2.31% |

### 5. Contactless adoption
Contactless adoption is calculated as:

`Contactless Spending / Total Spending`

The dashboard presents this percentage by country. It measures the share of spending made through contactless transactions, not the share of cards or transactions using contactless.

### 6. Cashback campaign – May 2024
The scenario evaluates Chilean cards making purchases at merchants outside Chile (`ctry_mrch`) during May 2024.

Campaign assumptions:
- Cashback rate: **7%** of eligible spending.
- Maximum cashback: **USD 50 per card**.
- Currency assumption: **USD**. This was used because the source brief/data did not conclusively establish the currency basis.

Results:

| Metric | Result |
|---|---:|
| Impacted cards | 1,987 |
| Eligible spending | USD 3,573,214.60 |
| Total cashback cost | USD 88,467.94 |
| Cards reaching the USD 50 cap | 1,332 |
| Cards below the cap | 655 |

Cashback is calculated per card as 7% of eligible spending, capped at USD 50, and then summed across impacted cards.

**Business interpretation:** 67.04% of impacted cards reached the cap (1,332 of 1,987). The cap therefore limits the payout for a substantial share of participants. Campaign profitability cannot be concluded from these data alone: incremental spending, retention, revenue, and campaign operating costs would also need to be measured.

## Assumptions and limitations
- USD is an assumption for the cashback scenario and should be confirmed with the business before operational use.
- Regional amounts may be denominated in different local currencies; cross-country comparisons may not be like-for-like.
- The cashback analysis estimates payout under the specified rule; it does not measure incremental spend or causal campaign lift.
- Country labels were standardized for reporting.
- 12,000 transactions did not match the MCG reference and were retained as `Unmapped`.
- A Power BI adjusted amount field was used for the regional ticket visual to reconcile a scale difference observed between the imported data and SQL results. The original amount field was retained. This adjustment must be confirmed against source units/currency before operational use.

## Dashboard
The Power BI report contains three pages:
- **Business Overview:** headline KPIs, quarterly card volume, quarterly ticket per credit card, and Top 10 merchant categories.
- **Regional & Technology:** regional average credit transaction by country and product, plus contactless adoption by country.
- **Cashback Campaign:** campaign KPIs, card distribution by cap status, and card counts by cashback range.

## How to run
1. Open the project root in VS Code.
2. Install the Python dependencies used by the notebooks and `config/database.py` (at minimum, the project's required DuckDB and pandas packages, plus the Excel-reading dependency used by the environment).
3. Keep source files in `data/` with the names expected by `config/database.py`.
4. Run the notebooks in order: exploration, cleaning, business metrics, cashback analysis.
5. Run the standalone `.sql` files in `sql/` using DuckDB (for example, through DBeaver). Confirm that paths in the SQL files are relative to the project root or adapt them to the local environment.
6. Open the `.pbix` file in Power BI Desktop. If the source path has changed, update the CSV source path in Power Query and refresh.

## Reproducibility checklist
- Confirm all SQL files execute independently in DuckDB.
- Confirm notebooks run from a clean kernel in the documented order.
- Confirm the Power BI file opens and its source path is valid.
- Remove personal absolute paths, credentials, tokens, and unnecessary local files.
- Do not commit confidential or restricted source data unless the challenge owner explicitly permits it.

# WARNING - Data Requirements

The cleaned transaction dataset (`fact_transactions.csv`), containing approximately 2.4 million records, is not included in this repository due to its large file size (approximately 247 MB).

To use the Power BI dashboard, you must first generate this file by running the data cleaning notebook:

`notebooks/02_data_cleaning.ipynb`

The notebook exports the cleaned dataset to:

`outputs/fact_transactions.csv`

Once generated:

1. Open the Power BI file (`.pbix`).
2. Go to **Transform Data → Data Source Settings**.
3. Update the source path to the locally generated `outputs/fact_transactions.csv`.
4. Apply changes and refresh the report.

**Note:** The dashboard depends on this dataset. Without it, the report cannot display the complete transaction metrics and visualizations.
