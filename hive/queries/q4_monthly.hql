USE mandi;
-- Q4: month-wise average price (best month to sell = highest value per crop)
SELECT commodity, MONTH(arrival_date) AS month_no, ROUND(AVG(modal_price),2) AS avg_modal
FROM mandi_opt GROUP BY commodity, MONTH(arrival_date) ORDER BY commodity, month_no;
