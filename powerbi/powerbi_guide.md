# Guía de dashboard — Power BI (Uber Rides)

> No es posible generar un archivo `.pbix` real desde este entorno (es un formato binario propietario). Esta guía documenta las medidas DAX y la estructura de páginas necesarias para construir el dashboard en Power BI Desktop, con las cifras reales ya validadas en el análisis SQL.

## Modelo de datos

Importar la tabla `rides` (o `fact_rides` si se conecta vía BigQuery). Es una tabla ancha de un solo hecho — no requiere relaciones complejas, solo columnas calculadas y medidas.

## Medidas DAX

```dax
Total Rides = COUNTROWS(rides)

Completed Rides = CALCULATE(COUNTROWS(rides), rides[booking_status] = "Completed")

Completion Rate % = DIVIDE([Completed Rides], [Total Rides])

Cancelled by Driver % =
DIVIDE(CALCULATE(COUNTROWS(rides), rides[booking_status] = "Cancelled by Driver"), [Total Rides])

Cancelled by Customer % =
DIVIDE(CALCULATE(COUNTROWS(rides), rides[booking_status] = "Cancelled by Customer"), [Total Rides])

Total Revenue = CALCULATE(SUM(rides[booking_value]), rides[booking_status] = "Completed")

Avg Booking Value = CALCULATE(AVERAGE(rides[booking_value]), rides[booking_status] = "Completed")

Avg Wait Time (VTAT) = CALCULATE(AVERAGE(rides[avg_vtat]), rides[booking_status] = "Completed")
```

## Estructura de páginas

**Página 1 — Panorama general**
- Tarjetas KPI: Total Rides (150,000), Completion Rate % (62%), Total Revenue, Avg Booking Value
- Gráfica de barras: embudo de booking_status (el hallazgo central)

**Página 2 — Cancelaciones**
- Gráfica de barras: razones de cancelación del conductor
- Gráfica de barras: razones de cancelación del cliente
- Tarjeta destacada: "18% de todos los viajes son cancelados por el conductor — el doble que por el cliente"

**Página 3 — Ingreso y flota**
- Gráfica de barras horizontales: ingreso por tipo de vehículo
- Gráfica de barras: participación de métodos de pago
- Filtro cruzado por tipo de vehículo

**Página 4 — Operación y demanda**
- Tabla: top 10 ubicaciones de recogida
- Gráfica de barras: viajes por día de la semana
- Tabla: tiempo promedio de espera y de viaje por tipo de vehículo

## Mockups

Ver `mockups/` para bocetos visuales de las 4 páginas.
