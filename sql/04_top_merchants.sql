
    WITH category_spending AS (

        SELECT
            COALESCE(m.mcg_name, 'Unmapped') AS mcg_name,
            SUM(t.amt) AS total_spending,
            COUNT(*) AS total_transactions

        FROM read_csv_auto(?) AS t

        LEFT JOIN read_xlsx(?) AS m

        ON t.mcg_id = m.mcg

        GROUP BY
            COALESCE(m.mcg_name, 'Unmapped')
    )

    SELECT
        mcg_name,
        total_transactions,
        ROUND(total_spending, 2) AS total_spending,

        ROUND(
            total_spending * 100.0 /
            SUM(total_spending) OVER (),
            2
        ) AS spending_percentage

    FROM category_spending

    ORDER BY spending_percentage DESC

    LIMIT 10