USE mandi;
-- Q1: average modal price per crop (top crops by price)
SELECT commodity, ROUND(AVG(modal_price),2) AS avg_modal, COUNT(*) AS records
FROM mandi_opt GROUP BY commodity ORDER BY avg_modal DESC;
