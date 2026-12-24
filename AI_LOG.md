# AI Log

## Purpose
AI assistance was used as a support tool during the Masterplop Analytics Engineer challenge. Suggestions were reviewed and tested by the project author; AI output was not treated as automatically correct.

## Areas where AI assistance was used
- Breaking down the challenge requirements into manageable tasks.
- Supporting the design and review of DuckDB SQL queries for exploration, cleaning, validation, and business metrics.
- Explaining SQL and DAX calculations.
- Troubleshooting Python, notebook, SQL, and Power BI issues.
- Suggesting dashboard layouts, chart types, titles, and formatting.
- Structuring the README and summarizing business findings.

## Examples of review and correction
- **Product type standardization:** an early volume query counted only English values. Validation revealed Spanish variants (`credito` and `debito`). The normalization logic was updated so both language variants map to canonical `Credit` and `Debit` values.
- **Cross-tool validation:** distinct-card counts were compared across DuckDB, the exported CSV, and Power BI. The initial discrepancy was traced to the SQL query excluding Spanish product-type variants; corrected counts were aligned across the workflow.
- **Regional ticket:** Power BI displayed a different amount scale from the SQL results. An adjusted amount field was introduced in Power BI to reconcile the visual with the SQL reference. This remains a documented assumption/limitation and must be confirmed against source units before operational use.
- **Cashback calculation:** the campaign output was checked at card level. The final calculation applies 7% to each card's eligible spending, caps the card-level amount at USD 50, and then sums the cashback cost.
- **Dashboard validation:** KPI totals and chart values were compared with calculated results before the dashboard was treated as complete.

## Human review and responsibility
The project author ran queries, inspected outputs, compared calculations between tools, and decided which changes to retain. The project author is responsible for the accuracy of submitted code, calculations, assumptions, dashboard, and conclusions.

## Known assumptions and limitations
- USD was assumed for the cashback scenario because the currency basis was not conclusively established.
- Regional transaction amounts may not be directly comparable across countries without confirming currency and conversion rules.
- The regional amount adjustment in Power BI requires confirmation against the source data's units.
- The analysis does not establish causal campaign lift or campaign profitability.
