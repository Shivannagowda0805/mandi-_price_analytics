USE mandi;

-- R1: Top 10 crops by average modal price (Rs/quintal), crops with at least 3 records
SELECT commodity, COUNT(*) AS records, ROUND(AVG(modal_price),0) AS avg_modal
FROM prices_text GROUP BY commodity HAVING COUNT(*) >= 3
ORDER BY avg_modal DESC LIMIT 10;

-- R2: Most widely traded crops: records and number of markets reporting
SELECT commodity, COUNT(*) AS records, COUNT(DISTINCT market) AS markets, COUNT(DISTINCT district) AS districts
FROM prices_text GROUP BY commodity ORDER BY records DESC LIMIT 10;

-- R3: Best 5 markets to sell Tomato (highest modal price)
SELECT market, district, modal_price
FROM prices_text WHERE commodity='Tomato' ORDER BY modal_price DESC LIMIT 5;

-- R4: Lowest 5 markets for Tomato (where NOT to sell)
SELECT market, district, modal_price
FROM prices_text WHERE commodity='Tomato' ORDER BY modal_price ASC LIMIT 5;

-- R5: Price spread (max - min) as a percentage of modal price, crops with at least 5 records
SELECT commodity, COUNT(*) AS records,
       ROUND(AVG(max_price - min_price),0) AS avg_spread,
       ROUND(AVG((max_price - min_price)/modal_price)*100,1) AS spread_pct
FROM prices_text WHERE modal_price > 0
GROUP BY commodity HAVING COUNT(*) >= 5
ORDER BY spread_pct DESC LIMIT 10;

-- R6: Biggest price gap between markets for the same crop (crops sold in at least 5 markets)
SELECT commodity, COUNT(DISTINCT market) AS markets,
       MIN(modal_price) AS lowest, MAX(modal_price) AS highest,
       MAX(modal_price) - MIN(modal_price) AS gap
FROM prices_text GROUP BY commodity
HAVING COUNT(DISTINCT market) >= 5
ORDER BY gap DESC LIMIT 10;

-- R7: Districts with the most mandi records
SELECT district, COUNT(*) AS records, COUNT(DISTINCT market) AS markets
FROM prices_text GROUP BY district ORDER BY records DESC LIMIT 10;
