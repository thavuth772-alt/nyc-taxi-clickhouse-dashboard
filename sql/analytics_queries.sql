-- MobilityOps ClickHouse analytics examples
-- Assumed table: trips
-- Suggested columns: pickup_datetime DateTime, dropoff_datetime DateTime,
-- passenger_count UInt8, trip_distance Float64, fare_amount Float64,
-- total_amount Float64, payment_type UInt8, pickup_zone String

-- 1. Daily trip volume and gross fare revenue
SELECT
    toDate(pickup_datetime) AS trip_date,
    count() AS total_trips,
    round(sum(fare_amount), 2) AS gross_fare_revenue,
    round(avg(trip_distance), 2) AS avg_trip_distance,
    round(avg(fare_amount), 2) AS avg_fare
FROM trips
WHERE pickup_datetime >= now() - INTERVAL 30 DAY
GROUP BY trip_date
ORDER BY trip_date;

-- 2. Revenue contribution by pickup zone
SELECT
    pickup_zone,
    count() AS trips,
    round(sum(fare_amount), 2) AS revenue,
    round(100 * revenue / sum(revenue) OVER (), 2) AS revenue_share_pct
FROM trips
WHERE pickup_datetime >= now() - INTERVAL 7 DAY
GROUP BY pickup_zone
ORDER BY revenue DESC
LIMIT 10;

-- 3. Demand by hour of day
SELECT
    toHour(pickup_datetime) AS pickup_hour,
    count() AS trip_count,
    round(avg(fare_amount), 2) AS avg_fare
FROM trips
WHERE pickup_datetime >= now() - INTERVAL 30 DAY
GROUP BY pickup_hour
ORDER BY pickup_hour;

-- 4. Payment mix
SELECT
    payment_type,
    count() AS trip_count,
    round(100 * trip_count / sum(trip_count) OVER (), 2) AS trip_share_pct
FROM trips
WHERE pickup_datetime >= now() - INTERVAL 30 DAY
GROUP BY payment_type
ORDER BY trip_count DESC;

-- 5. Data-quality checks: invalid distance, negative fare, missing passenger count
SELECT
    countIf(trip_distance <= 0) AS non_positive_distance_rows,
    countIf(fare_amount < 0) AS negative_fare_rows,
    countIf(passenger_count = 0) AS zero_passenger_rows,
    countIf(isNull(pickup_datetime)) AS missing_pickup_timestamp_rows
FROM trips;
