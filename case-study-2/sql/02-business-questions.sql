USE DATABASE hamster;
-- % of registered/known users that had a purchase
SELECT
    COUNT(DISTINCT o.user_id) AS "Total Known Users with Order",
    COUNT(DISTINCT u.user_id) AS "Total Known Users",
    ROUND(
        (
            (
                "Total Known Users with Order" / "Total Known Users"
            ) * 100
        ),
        1
    ) AS "% of Known Users with Order"
FROM
    users u
    LEFT JOIN orders o ON o.user_id = u.user_id;
    -- highest spending customer by user_id with returns and cancellations included
SELECT
    o.user_id AS "User ID",
    SUM(oi.sale_price) AS "Total Spend by User"
FROM
    orders o
    JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY
    o.user_id
ORDER BY
    "Total Spend by User" DESC
LIMIT
    3;
    -- Are males or females spending more per order (including returned or canceled)
SELECT
    u.gender AS "Gender",
    SUM(oi.sale_price) AS "Total Spend by Gender",
    COUNT(DISTINCT o.order_id) AS "Total Orders",
    ROUND(("Total Spend by Gender" / "Total Orders"), 2) AS "Spend per Order by Gender"
FROM
    orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN users u ON u.user_id = o.user_id
GROUP BY
    u.gender
ORDER BY
    "Spend per Order by Gender" DESC;
    -- demographic segments that spent the most total money by generation and gender
SELECT
    u.gender AS "Gender",
    CASE
        WHEN u.age >= 78 THEN 'Silent Generation'
        WHEN u.age BETWEEN 58
        AND 77 THEN 'Baby Boomer'
        WHEN u.age BETWEEN 42
        AND 57 THEN 'Generation X'
        WHEN u.age BETWEEN 26
        AND 41 THEN 'Millenial'
        WHEN u.age BETWEEN 10
        AND 25 THEN 'Generation Z'
        ELSE 'Generation Alpha'
    END AS "Demographic Segment",
    ROUND(SUM(oi.sale_price), 2) AS "Total Spend by Demographic Segment"
FROM
    orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN users u ON u.user_id = o.user_id
GROUP BY
    "Demographic Segment",
    "Gender"
ORDER BY
    "Total Spend by Demographic Segment" DESC
LIMIT
    2;
    -- demographic segments with the most orders
SELECT
    u.gender AS "Gender",
    CASE
        WHEN u.age >= 78 THEN 'Silent Generation'
        WHEN u.age BETWEEN 58
        AND 77 THEN 'Baby Boomer'
        WHEN u.age BETWEEN 42
        AND 57 THEN 'Generation X'
        WHEN u.age BETWEEN 26
        AND 41 THEN 'Millenial'
        WHEN u.age BETWEEN 10
        AND 25 THEN 'Generation Z'
        ELSE 'Generation Alpha'
    END AS "Demographic Segment",
    COUNT(DISTINCT o.order_id) AS "Total Orders by Demographic Segment"
FROM
    orders o
    JOIN order_items oi ON o.order_id = oi.order_id
    JOIN users u ON u.user_id = o.user_id
GROUP BY
    "Demographic Segment",
    "Gender"
ORDER BY
    "Total Orders by Demographic Segment" DESC
LIMIT
    2;
    -- within each segment what two product categories are the most popular
    WITH product_ranking AS (
        SELECT
            p.category AS "Category",
            u.gender AS "Gender",
            CASE
                WHEN u.age >= 78 THEN 'Silent Generation'
                WHEN u.age BETWEEN 58
                AND 77 THEN 'Baby Boomer'
                WHEN u.age BETWEEN 42
                AND 57 THEN 'Generation X'
                WHEN u.age BETWEEN 26
                AND 41 THEN 'Millenial'
                WHEN u.age BETWEEN 10
                AND 25 THEN 'Generation Z'
                ELSE 'Generation Alpha'
            END AS "Generation Demographic Segment",
            COUNT(DISTINCT o.order_id) AS "Total Orders by Demographic Segment",
            RANK() OVER(
                PARTITION BY "Generation Demographic Segment",
                "Gender"
                ORDER BY
                    "Total Orders by Demographic Segment" DESC
            ) AS "Product Category Rank by Demographic Segment"
        FROM
            orders o
            JOIN order_items oi ON o.order_id = oi.order_id
            JOIN users u ON u.user_id = o.user_id
            JOIN products p ON p.product_id = oi.product_id
        GROUP BY
            "Category",
            "Generation Demographic Segment",
            "Gender"
    )
SELECT
    *
FROM
    product_ranking
WHERE
    "Product Category Rank by Demographic Segment" <= 2
ORDER BY
    "Generation Demographic Segment",
    "Gender",
    "Product Category Rank by Demographic Segment";