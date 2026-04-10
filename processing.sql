SELECT * FROM task1_table;

ALTER TABLE task1_table ADD price_usd DECIMAL(10,2);

UPDATE task1_table 
SET price_usd = IIF(LEFT(price, 1) = 'ˆ', 
                    CAST(REPLACE(REPLACE(price, 'ˆ', ''), '$', '') AS DECIMAL(10,2)) * 1.2,
                    CAST(REPLACE(REPLACE(price, 'ˆ', ''), '$', '') AS DECIMAL(10,2))
               );

SELECT * FROM task1_table;

SELECT
	year,
	COUNT(id) AS 'book_count',
	CAST(AVG(price_usd) AS DECIMAL(10,2)) AS 'average_price'
FROM task1_table
GROUP BY year
ORDER BY year;

--ALTER TABLE task1_table DROP COLUMN price_usd;