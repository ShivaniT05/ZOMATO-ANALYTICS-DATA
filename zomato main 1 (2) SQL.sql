-- Q.3) Find the Numbers of Restaurants based on City and Country

----- City Count -----
SELECT city, COUNT(restaurantid)
FROM main1
GROUP BY city;

----- With CountryName column -----
SELECT countryName, COUNT(restaurantid)
FROM main1
GROUP BY countryName;

----- OR (If country column is not present in main1) -----
SELECT country, COUNT(restaurantid)
FROM main1 m
LEFT JOIN country c
ON m.countrycode = c.countrycode
GROUP BY country; 

------ Q4) Total Restaurants Open Year-wise

SELECT year, COUNT(*)
FROM main1
GROUP BY year;



------ Total Restaurants Open Month-wise

SELECT monthname, COUNT(*)
FROM main1
GROUP BY monthname;



------ Total Restaurants Open Quarter-wise

SELECT quarter, COUNT(*)
FROM main1
GROUP BY quarter
ORDER BY quarter;


------ Q5) Count of Restaurants based on Average Ratings

SELECT COUNT(RestaurantID) AS restro_count
FROM main1
WHERE rating > (
    SELECT AVG(rating)
    FROM main1
);
------ Q6) Create buckets based on Average Price of reasonable size 
------ and find out how many restaurants fall in each bucket

SELECT Average_Cost_for_two, COUNT(*) AS total
FROM (
    SELECT
        CASE
            WHEN Average_Cost_for_two BETWEEN 0 AND 300 THEN '0-300'
            WHEN Average_Cost_for_two BETWEEN 301 AND 600 THEN '301-600'
            WHEN Average_Cost_for_two BETWEEN 601 AND 1000 THEN '601-1000'
            WHEN Average_Cost_for_two BETWEEN 1001 AND 430000 THEN '10001-430000'
            ELSE 'others'
        END AS Average_Cost_for_two
    FROM main1
) AS subquery
GROUP BY Average_Cost_for_two;


------ Q7) Percentage of Restaurants based on "Has_Table_booking"

SELECT has_table_booking,
COUNT(*) AS total,
ROUND((COUNT(*) / (SELECT COUNT(*) FROM main1)) * 100, 2) AS percentage
FROM main1
GROUP BY has_table_booking;

------ Q8) Percentage of Restaurants based on "Has_Online_delivery"

SELECT has_online_delivery,
COUNT(*) AS total,
ROUND((COUNT(*) / (SELECT COUNT(*) FROM main1)) * 100, 2) AS percentage
FROM main1
GROUP BY has_online_delivery;
------ Q9) Top 10 Cuisine based on City Count

SELECT COUNT(city), cuisines
FROM main1
GROUP BY cuisines
ORDER BY COUNT(city) DESC
LIMIT 10;