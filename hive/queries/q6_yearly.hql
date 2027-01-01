USE mandi;
-- Q6: year-wise price trend
SELECT commodity, YEAR(arrival_date) AS yr, ROUND(AVG(modal_price),2) AS avg_modal
FROM mandi_opt GROUP BY commodity, YEAR(arrival_date) ORDER BY commodity, yr;
