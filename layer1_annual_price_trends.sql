SELECT
    EXTRACT(YEAR FROM price_date)            AS year,
    COUNT(*)                                 AS trading_days,
    ROUND(AVG(wti_usd), 2)                   AS avg_wti,
    ROUND(MIN(wti_usd), 2)                   AS min_wti,
    ROUND(MAX(wti_usd), 2)                   AS max_wti,
    ROUND(AVG(brent_usd), 2)                 AS avg_brent,
    ROUND(MIN(brent_usd), 2)                 AS min_brent,
    ROUND(MAX(brent_usd), 2)                 AS max_brent,
    ROUND(AVG(brent_usd) - AVG(wti_usd), 2) AS brent_wti_spread
FROM crude_oil_prices
WHERE wti_usd IS NOT NULL
  AND brent_usd IS NOT NULL
GROUP BY EXTRACT(YEAR FROM price_date)
ORDER BY year ASC;