WITH annual_prices AS (
    SELECT
        EXTRACT(YEAR FROM price_date)            AS year,
        ROUND(AVG(wti_usd), 2)                   AS avg_wti,
        ROUND(AVG(brent_usd), 2)                 AS avg_brent,
        ROUND(AVG(brent_usd) - AVG(wti_usd), 2) AS brent_wti_spread
    FROM crude_oil_prices
    WHERE wti_usd IS NOT NULL
      AND brent_usd IS NOT NULL
    GROUP BY EXTRACT(YEAR FROM price_date)
),

annual_changes AS (
    SELECT
        year,
        avg_wti,
        avg_brent,
        brent_wti_spread,
        LAG(avg_wti) OVER (ORDER BY year)             AS prev_year_wti,
        ROUND(
            ((avg_wti - LAG(avg_wti) OVER (ORDER BY year))
            / LAG(avg_wti) OVER (ORDER BY year)) * 100
        , 1)                                          AS wti_yoy_change_pct
    FROM annual_prices
)

SELECT
    year,
    avg_wti,
    avg_brent,
    brent_wti_spread,
    wti_yoy_change_pct,
    CASE
        WHEN wti_yoy_change_pct >= 30             THEN 'Price boom'
        WHEN wti_yoy_change_pct <= -30            THEN 'Price crash'
        WHEN wti_yoy_change_pct BETWEEN 10 AND 29 THEN 'Rising market'
        WHEN wti_yoy_change_pct BETWEEN -29 AND -10 THEN 'Falling market'
        WHEN wti_yoy_change_pct IS NULL           THEN 'Insufficient data'
        ELSE                                          'Stable market'
    END                                           AS market_condition
FROM annual_changes
ORDER BY year ASC;