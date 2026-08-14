# 🚗 Uber Rides Operational Analysis (SQL)

Análisis SQL operativo de 150,000 reservas de Uber en el área de Delhi/Gurgaon (2024). Este proyecto es la versión en SQL del análisis previo en Google Sheets ([google-sheets-uber-analysis](https://github.com/eleazarsoto/google-sheets-uber-analysis)), reconstruido con consultas reales sobre una base SQLite y preparado para BigQuery + Power BI.

*Parte de mi [Data Analytics Portfolio](https://github.com/eleazarsoto/data-analytics-portfolio) · Crédito: [Oráculo Analytics](https://oraculoanalytics.com)*

---

## 📋 Resumen del proyecto

- **Fuente:** `Uber.csv` — 150,000 registros de reservas, 21 columnas
- **Área:** Delhi/Gurgaon, India · **Periodo:** 2024 completo
- **Registros únicos:** 148,767 (se detectaron y documentaron 1,233 booking IDs duplicados en el CSV original — 0.8% del total)
- **Herramientas:** SQLite, SQL, Python (matplotlib), BigQuery (esquema estrella), Power BI

## 🔍 Preguntas de negocio analizadas

- ¿Qué porcentaje de reservas se completan realmente?
- ¿Por qué cancelan los conductores y los clientes?
- ¿Qué método de pago prefieren los clientes?
- ¿Qué tipo de vehículo genera más ingreso?
- ¿Dónde se concentra la demanda?

## 💡 Hallazgos clave

1. **38% de las reservas nunca se completan.** El desglose: 18% canceladas por el conductor, 7% por el cliente, 7% sin conductor disponible, 6% incompletas. Las cancelaciones del conductor son, por mucho, la mayor fuga del embudo — el doble que las del cliente.
2. **No hay una causa dominante de cancelación del conductor** — las 4 razones registradas (problema con el cliente, cliente enfermo, problema personal/del vehículo, exceso de pasajeros) están repartidas casi por igual, entre 6,644 y 6,777 casos cada una.
3. **"Dirección equivocada" es la razón más común de cancelación del cliente**, aunque muy cerca de "cambio de planes" y "el conductor no se acerca al punto de recogida".
4. **UPI domina los pagos** con 45% de los viajes completados, casi el doble que efectivo (24.8%).
5. **Auto genera el mayor ingreso total** ($11.6M) — no por tarifa promedio (que es prácticamente igual entre todos los tipos de vehículo, ~$505-512), sino por volumen: es el tipo de vehículo más solicitado.

## 📊 Gráficas

| # | Gráfica | Hallazgo |
|---|---------|----------|
| 1 | `charts/01_booking_status_funnel.png` | 38% de los viajes nunca se completan; el conductor cancela el doble que el cliente |
| 2 | `charts/02_driver_cancellation_reasons.png` | Ninguna razón domina las cancelaciones del conductor |
| 3 | `charts/03_customer_cancellation_reasons.png` | "Dirección equivocada" lidera las cancelaciones del cliente |
| 4 | `charts/04_payment_method_share.png` | UPI es el método de pago preferido |
| 5 | `charts/05_revenue_by_vehicle_type.png` | Auto genera el mayor ingreso, por volumen |

## 🗂️ Estructura del repositorio

```
uber-sql-analysis/
├── data/                       # Uber.csv original
├── sql/
│   ├── uber_analysis.sql       # schema SQLite + 10 consultas documentadas
│   └── schema_bigquery.sql     # esquema estrella para BigQuery
├── charts/                     # 5 gráficas (PNG)
├── powerbi/
│   ├── powerbi_guide.md        # medidas DAX + estructura del dashboard
│   └── mockups/                # mockups visuales de las páginas
├── Executive_Decision.md       # documento de decisión ejecutivo
├── Executive_Summary_Simple.md # resumen en lenguaje simple
└── README.md
```

## 🛠️ Metodología

1. Se cargó el CSV a una base SQLite (`uber.db`), limpiando comillas literales en los IDs y detectando 1,233 booking IDs duplicados (se conservó solo la primera ocurrencia de cada uno).
2. Se documentaron 10 consultas SQL de negocio respondiendo preguntas concretas de la operación.
3. Se generaron 5 gráficas reales (no mockups) consultando directamente la base, con títulos en formato título-conclusión.
4. Se diseñó un esquema estrella (`schema_bigquery.sql`) para llevar el mismo análisis a BigQuery.
5. Se documentó una guía de dashboard en Power BI con medidas DAX y mockups de las páginas.

---

# 🚗 Uber Rides Operational Analysis (SQL) — English

SQL operational analysis of 150,000 Uber bookings in the Delhi/Gurgaon area (2024). This is the SQL follow-up to my earlier Google Sheets analysis ([google-sheets-uber-analysis](https://github.com/eleazarsoto/google-sheets-uber-analysis)), rebuilt with real queries against a SQLite database and prepared for BigQuery + Power BI.

*Part of my [Data Analytics Portfolio](https://github.com/eleazarsoto/data-analytics-portfolio) · Credit: [Oráculo Analytics](https://oraculoanalytics.com)*

## 📋 Project overview

- **Source:** `Uber.csv` — 150,000 booking records, 21 columns
- **Area:** Delhi/Gurgaon, India · **Period:** full year 2024
- **Unique records:** 148,767 (1,233 duplicate booking IDs were found and documented in the original CSV — 0.8% of the total)
- **Tools:** SQLite, SQL, Python (matplotlib), BigQuery (star schema), Power BI

## 💡 Key findings

1. **38% of bookings never complete.** Breakdown: 18% cancelled by the driver, 7% by the customer, 7% no driver found, 6% incomplete. Driver cancellations are by far the biggest leak in the funnel — double the customer cancellation rate.
2. **No single reason dominates driver cancellations** — the 4 recorded reasons (customer-related issue, sick customer, personal/vehicle issue, over-capacity) are almost evenly split, between 6,644 and 6,777 cases each.
3. **"Wrong address" is the top customer cancellation reason**, though very close to "change of plans" and "driver not moving towards pickup."
4. **UPI dominates payments** at 45% of completed rides, nearly double cash (24.8%).
5. **Auto generates the highest total revenue** ($11.6M) — driven by ride volume, not average fare, which is nearly identical across vehicle types (~$505-512).

## 🛠️ Methodology

Same five-step process as above: load the CSV into SQLite (cleaning quoted IDs and flagging 1,233 duplicate booking IDs), document 10 business-question SQL queries, generate 5 real charts (not mockups) with title-as-conclusion styling, design a BigQuery star schema, and document a Power BI dashboard guide with DAX measures and page mockups.
