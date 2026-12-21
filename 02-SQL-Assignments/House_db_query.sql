USE house_db;

SELECT count(*) FROM price_dataset;

SET SQL_SAFE_UPDATES = 0;

# 1. Most expensive zone on avg
SELECT MSZoning, ROUND(AVG(SalePrice)) AS avg_price
FROM price_dataset
WHERE SalePrice IS NOT NULL AND MSZoning IS NOT NULL
GROUP BY MSZoning
ORDER BY avg_price DESC; 

# 2. Houses per Bldgtype
SELECT BldgType, count(BldgType) AS houses
FROM price_dataset
WHERE SalePrice IS NOT NULL
GROUP BY BldgType
ORDER BY houses DESC;

# 3. Selling price for newer houses
SELECT CASE WHEN YearBuilt < 1950 THEN "Before 1950"
			WHEN YearBuilt < 1980 THEN "1950-1980"
            WHEN YearBuilt < 1990 THEN "1980-1990"
            ELSE "2000-2010" END AS era,
	ROUND(AVG(SalePrice)) AS avg_price,
	count(*) AS n
FROM price_dataset
GROUP BY era
ORDER BY avg_price DESC;

# 4. Houses priced above overall average
SELECT * 
FROM price_dataset
WHERE SalePrice > (SELECT AVG(SalePrice) FROM price_dataset)
ORDER BY SalePrice DESC;

# 5. Influence of Overall Condition on avg price
SELECT OverallCond , ROUND(AVG(SalePrice)) AS avg_price , count(*) AS n
FROM price_dataset
GROUP BY OverallCond
ORDER BY OverallCond;

# 6. exterior types having avg_price > 150000 and >= 20 sales
SELECT Exterior1st ,ROUND(AVG(SalePrice)) AS avg_price ,COUNT(Exterior1st) AS n
FROM price_dataset
GROUP BY Exterior1st
HAVING avg_price > 150000 AND n >= 20;

# 7. Rank exterior types by average price (CTE + window function)
WITH ext_avg AS (
	SELECT Exterior1st, AVG(SalePrice) AS avg_price
	FROM price_dataset
	WHERE SalePrice IS NOT NULL
	GROUP BY Exterior1st
)
SELECT Exterior1st, ROUND(avg_price) AS avg_price,
		RANK() OVER (ORDER BY avg_price DESC) AS rank_price
FROM ext_avg;

# 8. Remolded versus not remolded
SELECT CASE WHEN YearRemodAdd != YearBuilt THEN "Remoadd"
			ELSE "Not Remoadd" END AS remodadd_status,
            COUNT(*) AS houses,
            max(SalePrice) AS max_price,
            min(SalePrice) AS min_price
FROM price_dataset
GROUP BY remodadd_status;

# 9. avg lot size for each bldg type
SELECT BldgType , ROUND(AVG(LotArea)) AS avg_lot
FROM price_dataset
GROUP BY BldgType;

# 10. gap between its highest and lowest sale price for BldgType
SELECT BldgType, MAX(SalePrice) AS Highest_price, 
				 MIN(SalePrice) AS Lowest_price, 
				(MAX(SalePrice)- MIN(SalePrice)) as Gap
FROM price_dataset
GROUP BY BldgType;









