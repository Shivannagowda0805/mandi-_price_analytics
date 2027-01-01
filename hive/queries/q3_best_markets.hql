USE mandi;
-- Q3: best market per commodity (highest average modal price, min 50 records)
SELECT commodity, market, district, avg_modal, rnk FROM (
  SELECT commodity, market, district, ROUND(AVG(modal_price),2) AS avg_modal, COUNT(*) AS n,
         RANK() OVER (PARTITION BY commodity ORDER BY AVG(modal_price) DESC) AS rnk
  FROM mandi_opt GROUP BY commodity, market, district HAVING COUNT(*) >= 50
) t WHERE rnk <= 3 ORDER BY commodity, rnk;
