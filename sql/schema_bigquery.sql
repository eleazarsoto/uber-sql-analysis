-- =====================================================================
-- Uber Rides — esquema estrella para BigQuery
-- Hechos: fact_rides (1 fila por reserva)
-- Dimensiones: dim_vehicle, dim_location, dim_payment, dim_date, dim_status
-- =====================================================================

CREATE TABLE `uber.dim_vehicle` (
    vehicle_type STRING
);

CREATE TABLE `uber.dim_location` (
    location_name STRING
);

CREATE TABLE `uber.dim_payment` (
    payment_method STRING
);

CREATE TABLE `uber.dim_date` (
    date_key   DATE,
    year       INT64,
    month      INT64,
    day_of_week STRING
);

CREATE TABLE `uber.fact_rides` (
    booking_id             STRING,
    booking_date           DATE,
    booking_status          STRING,
    customer_id             STRING,
    vehicle_type            STRING,
    pickup_location          STRING,
    drop_location            STRING,
    avg_vtat                 NUMERIC,
    avg_ctat                 NUMERIC,
    driver_cancel_reason     STRING,
    customer_cancel_reason   STRING,
    incomplete_reason        STRING,
    booking_value             NUMERIC,
    ride_distance             NUMERIC,
    driver_rating             NUMERIC,
    customer_rating           NUMERIC,
    payment_method            STRING
);

-- Validación 1: embudo de estatus debe reproducir la Fase de análisis SQL
SELECT booking_status, COUNT(*) AS n,
       ROUND(100.0 * COUNT(*) / SUM(COUNT(*)) OVER (), 1) AS pct
FROM `uber.fact_rides`
GROUP BY booking_status
ORDER BY n DESC;

-- Validación 2: ingreso por tipo de vehículo (solo completados)
SELECT vehicle_type, ROUND(SUM(booking_value), 2) AS revenue
FROM `uber.fact_rides`
WHERE booking_status = 'Completed'
GROUP BY vehicle_type
ORDER BY revenue DESC;
