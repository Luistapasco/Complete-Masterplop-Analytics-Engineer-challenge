WITH card_spending AS (

        SELECT
            YEAR(
                TRY_STRPTIME(
                    TRIM(prch_date),
                    ['%d/%m/%Y', '%d-%m-%Y']
                )
            ) AS year,

            QUARTER(
                TRY_STRPTIME(
                    TRIM(prch_date),
                    ['%d/%m/%Y', '%d-%m-%Y']
                )
            ) AS quarter,

            card_id,

            SUM(amt) AS card_total_spending

        FROM read_csv_auto('../data/transactions.csv') --Path to the CSV file

        WHERE LOWER(
            STRIP_ACCENTS(TRIM(product_type))
        ) = 'credit'

        GROUP BY
            year,
            quarter,
            card_id
    )

    SELECT
        year,
        'Q' || quarter AS quarter,

        COUNT(*) AS total_cards,

        ROUND(SUM(card_total_spending), 2)
            AS total_spending,

        ROUND(AVG(card_total_spending), 2)
            AS average_ticket_per_card

    FROM card_spending

    GROUP BY year, quarter

    ORDER BY year, quarter