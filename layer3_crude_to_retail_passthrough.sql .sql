WITH weekly_crude AS (
    SELECT
        DATE_TRUNC('week', price_date)        AS week_start,
        ROUND(AVG(wti_usd), 2)                AS avg_wti_weekly,
        ROUND(AVG(brent_usd), 2)              AS avg_brent_weekly
    FROM crude_oil_prices
    WHERE wti_usd IS NOT NULL
    GROUP BY DATE_TRUNC('week', price_date)
),

weekly_retail AS (
    SELECT
        price_date                            AS week_start,
        us_regular_avg,
        east_coast,
        west_coast,
        gulf_coast
    FROM gasoline_retail_prices
    WHERE us_regular_avg IS NOT NULL
)

SELECT
    r.week_start,
    EXTRACT(YEAR FROM r.week_start)           AS year,
    EXTRACT(MONTH FROM r.week_start)          AS month,
    c.avg_wti_weekly,
    c.avg_brent_weekly,
    r.us_regular_avg,
    r.east_coast,
    r.west_coast,
    r.gulf_coast,
    ROUND(r.us_regular_avg / c.avg_wti_weekly * 42, 4)   AS retail_to_crude_ratio,
    ROUND(r.us_regular_avg - LAG(r.us_regular_avg)
        OVER (ORDER BY r.week_start), 3)                  AS retail_wow_change,
    ROUND(c.avg_wti_weekly - LAG(c.avg_wti_weekly)
        OVER (ORDER BY r.week_start), 2)                  AS crude_wow_change
FROM weekly_retail r
INNER JOIN weekly_crude c
    ON r.week_start = c.week_start
ORDER BY r.week_start ASC;