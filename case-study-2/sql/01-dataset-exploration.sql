USE DATABASE hamster;
-- how many known users do we have
SELECT
    COUNT(DISTINCT user_id) AS "Total of Known Users"
FROM
    users;
-- in what country do we have the most known users
SELECT
    country,
    COUNT(DISTINCT user_id) AS "Total of Known Users"
FROM
    users
GROUP BY
    country
ORDER BY
    "Total of Known Users" DESC
LIMIT
    1;
-- what percent of all known users are from the country with the most known users
SELECT
    country,
    COUNT(DISTINCT user_id) AS "Known Users by Country",
    SUM("Known Users by Country") OVER() AS "Total of Known Users",
    ROUND(
        (
            (
                "Known Users by Country" / "Total of Known Users"
            ) * 100
        ),
        1
    ) AS "% of Known Users by Country"
FROM
    users
GROUP BY
    country
ORDER BY
    "Known Users by Country" DESC
LIMIT
    1;
-- what percent of known  US users are from Wisconsin
SELECT
    country,
    state,
    COUNT(DISTINCT user_id) AS "Known Users by State",
    SUM("Known Users by State") OVER() AS "Total of Known Users by Country",
    ROUND(
        (
            (
                "Known Users by State" / "Total of Known Users by Country"
            ) * 100
        ),
        1
    ) AS "% of Known Users by State"
FROM
    users
WHERE
    country = 'United States'
GROUP BY
    country,
    state
ORDER BY
    state = 'Wisconsin' DESC
LIMIT
    1;
-- average age of our known users
SELECT
    ROUND(AVG(age), 1) AS "Average Age of Known Users"
FROM
    users;
-- what % of known users are female
SELECT
    gender,
    COUNT(DISTINCT user_id) AS "Total of Known Users by Gender",
    SUM("Total of Known Users by Gender") OVER() AS "Total of Known Users",
    ROUND(
        (
            (
                "Total of Known Users by Gender" / "Total of Known Users"
            ) * 100
        ),
        1
    ) AS "% of Known Users by Gender"
FROM
    users
GROUP BY
    gender
ORDER BY
    gender = 'F' DESC
LIMIT
    1;
-- largest source of traffic for known users
SELECT
    traffic_source,
    COUNT(DISTINCT user_id) AS "Traffic Source Totals by Known Users"
FROM
    users
GROUP BY
    traffic_source
ORDER BY
    "Traffic Source Totals by Known Users" DESC
LIMIT
    1;
-- Number of new users registered in 2023
SELECT
    EXTRACT(year, created_at) AS year,
    COUNT(DISTINCT user_id) AS "Total Users Registered by Year"
FROM
    users
GROUP BY
    year
ORDER BY
    year = '2023' DESC
LIMIT
    1;