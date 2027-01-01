USE mandi;
-- Q2: volatility = coefficient of variation (stddev / mean * 100). Higher = riskier
SELECT commodity, ROUND(AVG(modal_price),2) AS mean_price, ROUND(STDDEV_POP(modal_price),2) AS std_dev,
       ROUND(STDDEV_POP(modal_price)/AVG(modal_price)*100,2) AS cv_percent
FROM mandi_opt GROUP BY commodity ORDER BY cv_percent DESC;
