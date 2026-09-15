
USE YellowTaxiDB

/* ==============================================================
   01 — EXECUTIVE KPIs
   ============================================================== */
-- 1. What are the total trips and total revenue for May 2026?

SELECT 
    COUNT(Vendorid) AS Total_trips,
    CONCAT('$', ROUND(SUM(total_amount), 2)) AS Formatted_Total_revenue,
    ROUND(SUM(total_amount), 2) AS Total_revenue
FROM NYC_Yellow_Trip1;

-- 2. What are the average fare, distance, duration, speed, and revenue per mile?

SELECT 
    ROUND(AVG(fare_amount), 2) AS Avg_fare,
    ROUND(AVG(trip_distance), 2) AS Avg_trip_distance,
    ROUND(AVG(speed_mph), 2) AS Avg_speed,
    ROUND(AVG(revenue_per_mile), 2) AS Avg_rev_per_mile
FROM NYC_Yellow_Trip1;


 /* ==============================================================
   02 — DEMAND ANALYSIS
   ============================================================== */
-- 3. What hours have the highest trip demand?
SELECT TOP 10
    pickup_hour,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY pickup_hour
ORDER BY Total_trips DESC;

-- 4. Which days of the week have the highest demand?
SELECT 
    pickup_day,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY pickup_day
ORDER BY total_trips DESC;

-- 5. What percentage of trips occur on weekdays versus weekends?
SELECT 
    day_type,
    COUNT(Vendorid) AS total_trips,
    ROUND(COUNT(Vendorid) * 100.0 / SUM(COUNT(Vendorid)) OVER(), 2) AS Percentage
FROM NYC_Yellow_Trip1
GROUP BY day_type;

-- 6. What are the busiest hours within weekdays and weekends?
SELECT 
    day_type,
    pickup_hour,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY day_type, pickup_hour
ORDER BY total_trips DESC;

-- 7. How does demand vary by time of day?
SELECT 
    time_of_day,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY time_of_day
ORDER BY total_trips DESC;

SELECT CASE 
            WHEN pickup_hour BETWEEN 6 AND 11 THEN 'Morning (6am-11am)'
            WHEN pickup_hour BETWEEN 12 AND 16 THEN 'Afternoon (12pm-4pm)'
            WHEN pickup_hour BETWEEN 17 AND 21 THEN 'Evening (5pm-9pm)'
            ELSE 'Night (10pm-5am)'
       END AS time_of_day,
       COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY CASE 
            WHEN pickup_hour BETWEEN 6 AND 11 THEN 'Morning (6am-11am)'
            WHEN pickup_hour BETWEEN 12 AND 16 THEN 'Afternoon (12pm-4pm)'
            WHEN pickup_hour BETWEEN 17 AND 21 THEN 'Evening (5pm-9pm)'
            ELSE 'Night (10pm-5am)'
       END
ORDER BY total_trips DESC;

-- 8. Which hours have the highest revenue relative to trip volume?
SELECT TOP 5
    pickup_hour,
    ROUND(SUM(total_amount), 2) AS total_revenue,
    COUNT(Vendorid) AS Trip_volume,
    ROUND(SUM(total_amount) / COUNT(Vendorid), 2) AS revenue_per_trip
FROM NYC_Yellow_Trip1
GROUP BY pickup_hour
ORDER BY revenue_per_trip DESC;


/* ==============================================================
   03 — REVENUE ANALYSIS
   ============================================================== */
-- 9. Which pickup borough generates the most revenue?
SELECT TOP 3
    pickup_borough,
    ROUND(SUM(total_amount), 0) AS total_revenue
FROM NYC_Yellow_Trip1
GROUP BY pickup_borough
ORDER BY total_revenue DESC;
 
-- 10. Which borough has the highest average revenue per trip?
SELECT TOP 1
    pickup_borough,
    ROUND(AVG(total_amount), 2) AS avg_revenue_per_trip
FROM NYC_Yellow_Trip1
GROUP BY pickup_borough
ORDER BY avg_revenue_per_trip DESC;
 
-- 11. Which payment method generates the most revenue?
SELECT 
    payment_method,
    ROUND(SUM(total_amount), 0) AS total_revenue
FROM NYC_Yellow_Trip1
GROUP BY payment_method
ORDER BY total_revenue DESC;
 
-- 12. Which trip-distance category generates the most revenue?
SELECT 
    trip_category,
    ROUND(SUM(total_amount), 0) AS total_revenue
FROM NYC_Yellow_Trip1
GROUP BY trip_category
ORDER BY total_revenue DESC;
 
-- 13.  Which zones generate the highest revenue?
SELECT 
    dropoff_service_zone,
    ROUND(SUM(total_amount), 0) AS total_revenue
FROM NYC_Yellow_Trip1
GROUP BY dropoff_service_zone
ORDER BY total_revenue DESC;


/* ==============================================================
   04 — CUSTOMER BEHAVIOR
   ============================================================== */
-- 14. What is the distribution of passenger counts?
SELECT 
    passenger_count,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY passenger_count
ORDER BY passenger_count ASC;
 
-- 15. SWhat percentage of trips use each payment method?
SELECT 
    payment_method,
    COUNT(Vendorid) AS total_trips,
    ROUND(COUNT(Vendorid) * 100.0 / SUM(COUNT(Vendorid)) OVER(), 2) AS percentage
FROM NYC_Yellow_Trip1
GROUP BY payment_method
ORDER BY total_trips DESC;
 
-- 16. Which payment method has the highest average tip percentage?
SELECT TOP 1
    payment_method,
    ROUND(AVG(tip_pct), 2) AS avg_tip_pct
FROM NYC_Yellow_Trip1
GROUP BY payment_method
ORDER BY avg_tip_pct DESC;
 
-- 17. How does average fare vary by passenger count?
SELECT
    passenger_count,
    COUNT(Vendorid) AS total_trips,
    CONCAT('$', ROUND(AVG(fare_amount), 2)) AS avg_fare_amt
FROM NYC_Yellow_Trip1
GROUP BY passenger_count
ORDER BY passenger_count ASC;
 

 /* ==============================================================
   05 — GEOGRAPHIC ANALYSIS
   ============================================================== */
 
-- 18. What are the top 10 routes by trip volume?
SELECT TOP 10
    pickup_Zone,
    dropoff_Zone,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY pickup_Zone, dropoff_Zone
ORDER BY total_trips DESC;
 
-- 19. Which borough-to-borough routes generate the most revenue? 
SELECT TOP 10
    pickup_Borough,
    dropoff_Borough,
    ROUND(SUM(total_amount), 0) AS total_revenue_dollars,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY pickup_Borough, dropoff_Borough
ORDER BY total_revenue_dollars DESC;
 
-- 20.Which routes have the highest average revenue? (min. 100 trips)
SELECT TOP 10
    pickup_Zone,
    dropoff_Zone,
    ROUND(AVG(total_amount), 2) AS avg_revenue,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
GROUP BY pickup_Zone, dropoff_Zone
HAVING COUNT(Vendorid) >= 100
ORDER BY avg_revenue DESC;
 
 
 /* ==============================================================
   06 — AIRPORT ANALYSIS
   ============================================================== */
 
-- 21. How do airport trips compare with non-airport trips in volume, revenue, distance, and duration?
SELECT 
    trip_type,
    COUNT(Vendorid) AS total_trips,
    ROUND(SUM(total_amount), 0) AS total_revenue_dollars,
    ROUND(AVG(trip_distance), 2) AS avg_trip_distance,
    ROUND(AVG(trip_duration_min), 2) AS avg_trip_duration_min
FROM NYC_Yellow_Trip1
GROUP BY trip_type
ORDER BY total_revenue_dollars DESC;
 
-- 22. Which airport-related zones generate the most revenue?
SELECT 
    pickup_Zone,
    ROUND(SUM(total_amount), 0) AS total_revenue_dollars
FROM NYC_Yellow_Trip1
WHERE pickup_Zone LIKE '%airport%'
GROUP BY pickup_Zone
ORDER BY total_revenue_dollars DESC;
 


/* ==============================================================
   07 — OPERATIONAL EFFICIENCY
   ============================================================== */ 
-- 23. Which hours have the lowest average speed?
SELECT 
    pickup_hour,
    ROUND(AVG(speed_mph),2) AS avg_speed_mph
FROM NYC_Yellow_Trip1
WHERE speed_mph > 0 
  AND trip_distance > 0
GROUP BY pickup_hour
ORDER BY avg_speed_mph ASC;   

-- 24. How does rush-hour speed compare with non-rush-hour speed?
WITH TripSpeeds AS (
    SELECT 
        trip_distance,
        DATEDIFF(second, tpep_pickup_datetime, tpep_dropoff_datetime) / 3600.0 AS duration_hours,
        DATEPART(weekday, tpep_pickup_datetime) AS day_of_week,
        DATEPART(hour, tpep_pickup_datetime) AS pickup_hour
    FROM NYC_Yellow_Trip1
    WHERE DATEDIFF(second, tpep_pickup_datetime, tpep_dropoff_datetime) > 0 
      AND trip_distance > 0
)
SELECT 
    CASE 
        WHEN day_of_week BETWEEN 2 AND 6 AND (pickup_hour BETWEEN 8 AND 10 OR pickup_hour BETWEEN 16 AND 19) THEN 'Rush Hour'
        ELSE 'Non-Rush Hour'
    END AS time_period,
    ROUND(AVG(trip_distance / duration_hours), 2) AS avg_speed_mph
FROM TripSpeeds
GROUP BY 
    CASE 
        WHEN day_of_week BETWEEN 2 AND 6 AND (pickup_hour BETWEEN 8 AND 10 OR pickup_hour BETWEEN 16 AND 19) THEN 'Rush Hour'
        ELSE 'Non-Rush Hour'
    END;

-- 25. How does trip duration vary by hour?
SELECT 
    pickup_hour,
    ROUND(AVG(trip_duration_min), 2) AS avg_duration_mins
FROM NYC_Yellow_Trip1
WHERE trip_duration_min > 0
GROUP BY pickup_hour
ORDER BY pickup_hour ASC;

-- 26. Which distance categories have the highest revenue per mile?
SELECT 
    CASE 
        WHEN trip_distance <= 2 THEN 'Short (0-2 miles)'
        WHEN trip_distance <= 5 THEN 'Medium (2-5 miles)'
        WHEN trip_distance <= 10 THEN 'Long (5-10 miles)'
        ELSE 'Extra Long (10+ miles)'
    END AS distance_category,
    ROUND(SUM(total_amount) / SUM(trip_distance), 2) AS revenue_per_mile
FROM NYC_Yellow_Trip1
WHERE trip_distance > 0
GROUP BY 
    CASE 
        WHEN trip_distance <= 2 THEN 'Short (0-2 miles)'
        WHEN trip_distance <= 5 THEN 'Medium (2-5 miles)'
        WHEN trip_distance <= 10 THEN 'Long (5-10 miles)'
        ELSE 'Extra Long (10+ miles)'
    END
ORDER BY revenue_per_mile DESC;

-- 27. Which boroughs have the longest average trips?
SELECT 
    pickup_Borough,
    ROUND(AVG(trip_distance), 2) AS avg_distance_miles,
    ROUND(AVG(trip_duration_min), 2) AS avg_duration_mins,
    COUNT(Vendorid) AS total_trips
FROM NYC_Yellow_Trip1
WHERE trip_duration_min > 0
GROUP BY pickup_Borough
ORDER BY avg_distance_miles DESC;
   

 
 
/* ==============================================================
   08 — TRENDS & ADVANCED SQL
   ============================================================== */
-- 28. What is the daily revenue trend?
SELECT 
    CAST(tpep_pickup_datetime AS DATE) AS trip_date,
    ROUND(SUM(total_amount), 2) AS daily_revenue,
    COUNT(Vendorid) AS daily_trips
FROM NYC_Yellow_Trip1
GROUP BY CAST(tpep_pickup_datetime AS DATE)
ORDER BY trip_date ASC;

-- 29. What is the day-over-day change in revenue?
WITH DailyRevenue AS (
    SELECT 
        CAST(tpep_pickup_datetime AS DATE) AS trip_date,
        SUM(total_amount) AS total_revenue
    FROM NYC_Yellow_Trip1
    GROUP BY CAST(tpep_pickup_datetime AS DATE)
)
SELECT 
    trip_date,
    ROUND(total_revenue, 2) AS current_day_revenue,
    ROUND(LAG(total_revenue) OVER (ORDER BY trip_date), 2) AS prev_day_revenue,
    ROUND(total_revenue - LAG(total_revenue) OVER (ORDER BY trip_date), 2) AS revenue_change_dollars,
    ROUND(((total_revenue - LAG(total_revenue) OVER (ORDER BY trip_date)) * 100.0) / LAG(total_revenue) OVER (ORDER BY trip_date), 2) AS pct_change
FROM DailyRevenue
ORDER BY trip_date ASC;

-- 30. What is the cumulative (running total) revenue throughout May?
SELECT 
    CAST(tpep_pickup_datetime AS DATE) AS trip_date,
    ROUND(SUM(total_amount), 0) AS daily_revenue,
    ROUND(SUM(SUM(total_amount)) OVER (ORDER BY CAST(tpep_pickup_datetime AS DATE) ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW), 0) AS cumulative_revenue_may
FROM NYC_Yellow_Trip1
WHERE tpep_pickup_datetime >= '2026-05-01' AND tpep_pickup_datetime < '2026-06-01'
GROUP BY CAST(tpep_pickup_datetime AS DATE)
ORDER BY trip_date ASC;

-- 31. Rank pickup zones within each borough by revenue
WITH BoroughZoneRevenue AS (
    SELECT 
        pickup_Borough,
        pickup_Zone,
        SUM(total_amount) AS total_revenue
    FROM NYC_Yellow_Trip1
    WHERE pickup_Borough IS NOT NULL AND pickup_Zone IS NOT NULL
    GROUP BY pickup_Borough, pickup_Zone
)
SELECT 
    pickup_Borough,
    pickup_Zone,
    ROUND(total_revenue, 0) AS total_revenue,
    DENSE_RANK() OVER (PARTITION BY pickup_Borough ORDER BY total_revenue DESC) AS revenue_rank
FROM BoroughZoneRevenue
ORDER BY pickup_Borough, revenue_rank;
 
-- 32. Rank pickup zones within each borough by trip volume
WITH BoroughZoneVolume AS (
    SELECT 
        pickup_Borough,
        pickup_Zone,
        COUNT(Vendorid) AS total_trips
    FROM NYC_Yellow_Trip1
    WHERE pickup_Borough IS NOT NULL AND pickup_Zone IS NOT NULL
    GROUP BY pickup_Borough, pickup_Zone
)
SELECT 
    pickup_Borough,
    pickup_Zone,
    total_trips,
    DENSE_RANK() OVER (PARTITION BY pickup_Borough ORDER BY total_trips DESC) AS volume_rank
FROM BoroughZoneVolume
ORDER BY pickup_Borough, volume_rank;


-- 33. What are the top 10 routes within each borough? (intra-borough only) 
WITH RankedRoutes AS (
    SELECT 
        pickup_Borough,
        pickup_Zone,
        dropoff_Zone,
        COUNT(Vendorid) AS total_trips,
        ROW_NUMBER() OVER (PARTITION BY pickup_Borough ORDER BY COUNT(Vendorid) DESC) AS route_rank
    FROM NYC_Yellow_Trip1
    WHERE pickup_Borough = dropoff_Borough
    GROUP BY pickup_Borough, pickup_Zone, dropoff_Zone
)
SELECT 
    pickup_Borough,
    route_rank,
    pickup_Zone,
    dropoff_Zone,
    total_trips
FROM RankedRoutes
WHERE route_rank <= 10
ORDER BY pickup_Borough, route_rank;
 
-- 34. What is the 7-day rolling average of daily trips?
WITH DailyTrips AS (
    SELECT 
        CAST(tpep_pickup_datetime AS DATE) AS trip_date,
        COUNT(Vendorid) AS trip_count
    FROM NYC_Yellow_Trip1
    GROUP BY CAST(tpep_pickup_datetime AS DATE)
)
SELECT 
    trip_date,
    trip_count AS daily_trips,
    AVG(trip_count) OVER (
        ORDER BY trip_date 
        ROWS BETWEEN 6 PRECEDING AND CURRENT ROW
    ) AS rolling_avg_7day_trips
FROM DailyTrips
ORDER BY trip_date ASC;
 

-- 35. Which day had the largest increase or decrease in revenue compared with the previous day?
WITH RevenueDiff AS (
    SELECT 
        CAST(tpep_pickup_datetime AS DATE) AS trip_date,
        SUM(total_amount) AS current_rev,
        LAG(SUM(total_amount)) OVER (ORDER BY CAST(tpep_pickup_datetime AS DATE)) AS prev_rev
    FROM NYC_Yellow_Trip1
    GROUP BY CAST(tpep_pickup_datetime AS DATE)
),
CalculatedChanges AS (
    SELECT 
        trip_date,
        ROUND(current_rev - prev_rev, 0) AS revenue_change,
        ABS(current_rev - prev_rev) AS absolute_revenue_change
    FROM RevenueDiff
    WHERE prev_rev IS NOT NULL
)
SELECT TOP 1 
    trip_date,
    revenue_change,
    CASE 
        WHEN revenue_change > 0 THEN 'Largest Single-Day Increase'
        ELSE 'Largest Single-Day Decrease'
    END AS swing_type
FROM CalculatedChanges
ORDER BY absolute_revenue_change DESC;

