USE mandi;
-- Q7: price spread = average (max - min) per crop
SELECT commodity, ROUND(AVG(max_price - min_price),2) AS avg_spread,
       ROUND(AVG((max_price - min_price)/modal_price*100),2) AS spread_percent
FROM mandi_opt GROUP BY commodity ORDER BY avg_spread DESC;
