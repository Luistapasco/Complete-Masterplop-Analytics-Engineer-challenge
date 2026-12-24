WITH transactions AS (
    SELECT
        card_id,
        CASE
            WHEN LOWER(STRIP_ACCENTS(TRIM(product_type)))
                 IN ('credit', 'credito')
                THEN 'Credit'
            WHEN LOWER(STRIP_ACCENTS(TRIM(product_type)))
                 IN ('debit', 'debito')
                THEN 'Debit'
            ELSE 'Unknown'
        END AS product_type,

        TRY_STRPTIME(
            TRIM(prch_date),
            ['%d/%m/%Y', '%d-%m-%Y']
        )::DATE AS purchase_date

    FROM read_csv_auto('data/db_transac.csv') -- File from the data lake
)

SELECT
    YEAR(purchase_date) AS year,
    'Q' || QUARTER(purchase_date) AS quarter,
    product_type,
    COUNT(DISTINCT card_id) AS total_cards

FROM transactions

WHERE purchase_date IS NOT NULL
  AND product_type IN ('Credit', 'Debit')

GROUP BY
    YEAR(purchase_date),
    QUARTER(purchase_date),
    product_type

ORDER BY
    YEAR(purchase_date),
    QUARTER(purchase_date),
    product_type;