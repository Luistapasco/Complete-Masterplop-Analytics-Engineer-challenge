

    SELECT
        ctry_card AS country,
        product_name,

        COUNT(*) AS total_transactions,

        ROUND(SUM(amt), 2) AS total_spending,

        ROUND(AVG(amt), 2) AS average_transaction_amount

    FROM read_csv_auto('../data/transactions.csv') -- CSV file containing transaction data

    WHERE LOWER(
        STRIP_ACCENTS(TRIM(product_type))
    ) = 'credit'

    AND UPPER(TRIM(ctry_card)) IN (
        'COLOMBIA',
        'ARGENTINA',
        'CHILE',
        'PERU',
        'ECUADOR',
        'BRAZIL',
        'BOLIVIA',
        'PARAGUAY',
        'URUGUAY',
        'VENEZUELA',
        'GUYANA',
        'SURINAME'
    )

    GROUP BY
        ctry_card,
        product_name

    ORDER BY
        ctry_card,
        average_transaction_amount DESC