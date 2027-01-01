USE mandi;
-- Q5: single best and worst month per crop
SELECT commodity, month_no, avg_modal, best_rank FROM (
  SELECT commodity, MONTH(arrival_date) AS month_no, ROUND(AVG(modal_price),2) AS avg_modal,
         RANK() OVER (PARTITION BY commodity ORDER BY AVG(modal_price) DESC) AS best_rank
  FROM mandi_opt GROUP BY commodity, MONTH(arrival_date)
) t WHERE best_rank = 1 ORDER BY commodity;
