    WITH eligible_transactions AS (
        SELECT
            card_id,
            amt
        FROM read_csv_auto(?)
        WHERE TRY_STRPTIME(
            TRIM(prch_date),
            ['%d/%m/%Y', '%d-%m-%Y']
        ) >= DATE '2024-05-01'
          AND TRY_STRPTIME(
            TRIM(prch_date),
            ['%d/%m/%Y', '%d-%m-%Y']
        ) < DATE '2024-06-01'

          AND LOWER(STRIP_ACCENTS(TRIM(product_type))) = 'credit'
          AND LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'chile'
          AND LOWER(STRIP_ACCENTS(TRIM(ctry_mrch))) <> 'chile'
    ),

    cashback_per_card AS (
        SELECT
            card_id,
            SUM(amt) AS eligible_spending,
            SUM(amt) * 0.07 AS calculated_cashback
        FROM eligible_transactions
        GROUP BY card_id
    )

    SELECT
        COUNT(*) AS impacted_cards,
        ROUND(SUM(eligible_spending), 2) AS total_eligible_spending,
        ROUND(SUM(calculated_cashback), 2) AS cashback_without_cap,
        ROUND(SUM(LEAST(calculated_cashback, 50)), 2) AS total_cashback_cost,
        SUM(CASE
            WHEN calculated_cashback > 50 THEN 1
            ELSE 0
        END) AS cards_reaching_cap
    FROM cashback_per_card