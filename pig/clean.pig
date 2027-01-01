-- Step 3: ETL / cleaning of raw Karnataka mandi data
REGISTER /opt/pig/lib/piggybank.jar;
DEFINE CsvLoader org.apache.pig.piggybank.storage.CSVExcelStorage(',', 'NO_MULTILINE', 'UNIX', 'SKIP_INPUT_HEADER');

raw = LOAD '/mandi/raw/karnataka_mandi.csv' USING CsvLoader AS (
        state:chararray, district:chararray, market:chararray, commodity:chararray,
        variety:chararray, grade:chararray, arrival_date:chararray,
        min_price:chararray, max_price:chararray, modal_price:chararray);

typed = FOREACH raw GENERATE
        TRIM(state) AS state, TRIM(district) AS district, TRIM(market) AS market,
        TRIM(commodity) AS commodity, TRIM(variety) AS variety,
        ToDate(arrival_date, 'dd/MM/yyyy') AS dt,
        (double)min_price AS min_price, (double)max_price AS max_price, (double)modal_price AS modal_price;

-- remove non-Karnataka rows, missing values, zero/negative prices, bad dates
valid = FILTER typed BY state == 'Karnataka' AND dt IS NOT NULL
        AND district IS NOT NULL AND district != '' AND market != '' AND commodity != ''
        AND min_price IS NOT NULL AND max_price IS NOT NULL AND modal_price IS NOT NULL
        AND min_price > 0 AND max_price > 0 AND modal_price > 0 AND max_price >= min_price;

dedup = DISTINCT valid;

clean = FOREACH dedup GENERATE state, district, market, commodity, variety,
        ToString(dt, 'yyyy-MM-dd') AS arrival_date, min_price, max_price, modal_price;

STORE clean INTO '/mandi/clean' USING PigStorage(',');

-- row counts for the report
raw_all = GROUP raw ALL;      raw_cnt   = FOREACH raw_all   GENERATE 'raw_rows',   COUNT(raw);
cln_all = GROUP clean ALL;    clean_cnt = FOREACH cln_all   GENERATE 'clean_rows', COUNT(clean);
STORE (UNION raw_cnt, clean_cnt) INTO '/mandi/pig_counts' USING PigStorage(',');
