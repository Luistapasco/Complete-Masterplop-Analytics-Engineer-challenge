    WITH transactions AS (
        SELECT
            CASE
                WHEN LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'mexico'
                    THEN 'Mexico'
                WHEN LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'brasil'
                  OR LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'brazil'
                    THEN 'Brazil'
                WHEN LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'peru'
                    THEN 'Peru'
                WHEN LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'panama'
                    THEN 'Panama'
                WHEN LOWER(STRIP_ACCENTS(TRIM(ctry_card))) = 'republica dominicana'
                    THEN 'Republica Dominicana'
                ELSE TRIM(ctry_card)
            END AS country,
            amt,
            is_contactless
        FROM read_csv_auto(?)
    )

    SELECT
        country,
        COUNT(*) AS total_transactions,
        ROUND(SUM(amt), 2) AS total_spending,
        ROUND(SUM(CASE
            WHEN is_contactless = 1 THEN amt
            ELSE 0
        END), 2) AS contactless_spending,
        ROUND(
            SUM(CASE
                WHEN is_contactless = 1 THEN amt
                ELSE 0
            END) * 100.0 / SUM(amt),
            2
        ) AS contactless_percentage
    FROM transactions
    GROUP BY country
    ORDER BY contactless_percentage DESC