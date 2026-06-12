WITH regional_yearly AS (
    SELECT
        EXTRACT(YEAR FROM price_date)              AS year,
        ROUND(AVG(us_regular_avg), 3)              AS national_avg,
        ROUND(AVG(east_coast), 3)                  AS avg_east_coast,
        ROUND(AVG(midwest), 3)                     AS avg_midwest,
        ROUND(AVG(gulf_coast), 3)                  AS avg_gulf_coast,
        ROUND(AVG(rocky_mountain), 3)              AS avg_rocky_mountain,
        ROUND(AVG(west_coast), 3)                  AS avg_west_coast
    FROM gasoline_retail_prices
    WHERE us_regular_avg IS NOT NULL
    GROUP BY EXTRACT(YEAR FROM price_date)
),

regional_spreads AS (
    SELECT
        year,
        national_avg,
        avg_east_coast,
        avg_midwest,
        avg_gulf_coast,
        avg_rocky_mountain,
        avg_west_coast,
        ROUND(
            GREATEST(avg_east_coast, avg_midwest, avg_gulf_coast,
                     avg_rocky_mountain, avg_west_coast)
            - LEAST(avg_east_coast, avg_midwest, avg_gulf_coast,
                    avg_rocky_mountain, avg_west_coast)
        , 3)                                       AS regional_price_gap,
        ROUND(avg_west_coast - national_avg, 3)    AS west_coast_premium,
        ROUND(avg_gulf_coast - national_avg, 3)    AS gulf_coast_discount,
        ROUND(avg_midwest - national_avg, 3)       AS midwest_vs_national,
        RANK() OVER (ORDER BY avg_west_coast DESC) AS west_coast_rank_all_time
    FROM regional_yearly
)

SELECT
    year,
    national_avg,
    avg_east_coast,
    avg_midwest,
    avg_gulf_coast,
    avg_rocky_mountain,
    avg_west_coast,
    regional_price_gap,
    west_coast_premium,
    gulf_coast_discount,
    midwest_vs_national,
    west_coast_rank_all_time,
    CASE
        WHEN regional_price_gap >= 0.50  THEN 'High regional inequality'
        WHEN regional_price_gap >= 0.25  THEN 'Moderate regional inequality'
        ELSE                                  'Low regional inequality'
    END                                        AS inequality_label
FROM regional_spreads
ORDER BY year ASC;