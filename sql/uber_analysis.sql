-- =====================================================================
-- Uber Rides Operational Analysis — SQL queries
-- Database: uber.db (SQLite)
-- Source: Uber.csv — 150,000 booking records (Delhi/Gurgaon area, 2024)
-- Author: Eleazar Soto | Oráculo Analytics
-- =====================================================================

-- ---------------------------------------------------------------------
-- SCHEMA
-- ---------------------------------------------------------------------
CREATE TABLE rides (
    booking_id             TEXT PRIMARY KEY,
    booking_date           TEXT,
    booking_time           TEXT,
    booking_status          TEXT,   -- Completed, Cancelled by Driver, Cancelled by Customer, No Driver Found, Incomplete
    customer_id             TEXT,
    vehicle_type            TEXT,
    pickup_location          TEXT,
    drop_location            TEXT,
    avg_vtat                REAL,   -- minutes: avg time for driver to reach pickup
    avg_ctat                REAL,   -- minutes: avg total trip time
    cancelled_by_customer    INTEGER,
    customer_cancel_reason   TEXT,
    cancelled_by_driver      INTEGER,
    driver_cancel_reason     TEXT,
    incomplete_ride          INTEGER,
    incomplete_reason        TEXT,
    booking_value            REAL,
    ride_distance             REAL,
    driver_rating             REAL,
    customer_rating           REAL,
    payment_method            TEXT
);

-- Nota de limpieza: el CSV original trae 150,000 filas, pero 1,233 booking_id
-- están duplicados (0.8%). Se cargaron solo las primeras ocurrencias
-- (148,767 filas únicas) usando booking_id como llave primaria.
-- Los IDs de booking_id y customer_id también venían envueltos en comillas
-- dobles literales (ej. '"CNR5884300"') y se limpiaron al cargar.


-- ---------------------------------------------------------------------
-- 1. Embudo de estatus de reserva
-- Pregunta de negocio: ¿qué porcentaje de viajes se completan realmente?
-- ---------------------------------------------------------------------
SELECT booking_status,
       COUNT(*) AS n,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM rides), 1) AS pct
FROM rides
GROUP BY booking_status
ORDER BY n DESC;


-- ---------------------------------------------------------------------
-- 2. Razones de cancelación por parte del conductor
-- Pregunta de negocio: ¿por qué cancelan los conductores? ¿hay una causa dominante?
-- ---------------------------------------------------------------------
SELECT driver_cancel_reason, COUNT(*) AS n
FROM rides
WHERE driver_cancel_reason IS NOT NULL
GROUP BY driver_cancel_reason
ORDER BY n DESC;


-- ---------------------------------------------------------------------
-- 3. Razones de cancelación por parte del cliente
-- Pregunta de negocio: ¿por qué cancelan los clientes?
-- ---------------------------------------------------------------------
SELECT customer_cancel_reason, COUNT(*) AS n
FROM rides
WHERE customer_cancel_reason IS NOT NULL
GROUP BY customer_cancel_reason
ORDER BY n DESC;


-- ---------------------------------------------------------------------
-- 4. Participación de métodos de pago (solo viajes completados)
-- Pregunta de negocio: ¿cómo prefieren pagar los clientes?
-- ---------------------------------------------------------------------
SELECT payment_method,
       COUNT(*) AS n,
       ROUND(100.0 * COUNT(*) / (SELECT COUNT(*) FROM rides WHERE booking_status = 'Completed'), 1) AS pct
FROM rides
WHERE booking_status = 'Completed'
GROUP BY payment_method
ORDER BY n DESC;


-- ---------------------------------------------------------------------
-- 5. Ingreso por tipo de vehículo (solo viajes completados)
-- Pregunta de negocio: ¿qué tipo de vehículo genera más ingreso?
-- ---------------------------------------------------------------------
SELECT vehicle_type,
       ROUND(SUM(booking_value), 2) AS revenue,
       COUNT(*)                     AS rides,
       ROUND(AVG(booking_value), 2) AS avg_value
FROM rides
WHERE booking_status = 'Completed'
GROUP BY vehicle_type
ORDER BY revenue DESC;


-- ---------------------------------------------------------------------
-- 6. Razones de viajes incompletos
-- Pregunta de negocio: cuando un viaje empieza pero no termina, ¿por qué?
-- ---------------------------------------------------------------------
SELECT incomplete_reason, COUNT(*) AS n
FROM rides
WHERE incomplete_reason IS NOT NULL
GROUP BY incomplete_reason
ORDER BY n DESC;


-- ---------------------------------------------------------------------
-- 7. Tiempo promedio de espera y de viaje por tipo de vehículo
-- Pregunta de negocio: ¿algún tipo de vehículo tarda más en llegar o en el viaje?
-- ---------------------------------------------------------------------
SELECT vehicle_type,
       ROUND(AVG(avg_vtat), 2) AS avg_wait_min,
       ROUND(AVG(avg_ctat), 2) AS avg_trip_min
FROM rides
WHERE booking_status = 'Completed'
GROUP BY vehicle_type
ORDER BY avg_wait_min DESC;


-- ---------------------------------------------------------------------
-- 8. Top 10 ubicaciones de recogida
-- Pregunta de negocio: ¿dónde se concentra la demanda?
-- ---------------------------------------------------------------------
SELECT pickup_location, COUNT(*) AS n
FROM rides
GROUP BY pickup_location
ORDER BY n DESC
LIMIT 10;


-- ---------------------------------------------------------------------
-- 9. Calificación promedio de conductor y cliente por tipo de vehículo
-- Pregunta de negocio: ¿hay diferencias de satisfacción entre tipos de vehículo?
-- ---------------------------------------------------------------------
SELECT vehicle_type,
       ROUND(AVG(driver_rating), 2)   AS avg_driver_rating,
       ROUND(AVG(customer_rating), 2) AS avg_customer_rating
FROM rides
WHERE booking_status = 'Completed'
GROUP BY vehicle_type
ORDER BY avg_driver_rating DESC;


-- ---------------------------------------------------------------------
-- 10. Volumen de viajes por día de la semana
-- Pregunta de negocio: ¿hay días con más demanda que otros?
-- ---------------------------------------------------------------------
SELECT CASE CAST(strftime('%w', booking_date) AS INTEGER)
           WHEN 0 THEN 'Sunday'    WHEN 1 THEN 'Monday'   WHEN 2 THEN 'Tuesday'
           WHEN 3 THEN 'Wednesday' WHEN 4 THEN 'Thursday' WHEN 5 THEN 'Friday'
           WHEN 6 THEN 'Saturday'
       END AS day_of_week,
       COUNT(*) AS rides
FROM rides
GROUP BY day_of_week
ORDER BY rides DESC;
