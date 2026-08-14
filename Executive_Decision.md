# Documento de decisión ejecutivo — Uber Rides Operational Analysis

## Contexto

De 150,000 reservas registradas en 2024, solo 62% se completan. El 38% restante se pierde en cuatro categorías: cancelación del conductor (18%), cancelación del cliente (7%), sin conductor disponible (7%) y viajes incompletos (6%).

## Hallazgo central

La cancelación del conductor es, por mucho, la mayor fuga del embudo — el doble que la cancelación del cliente. Al desglosar las razones, no hay una causa dominante: "problema relacionado con el cliente", "cliente enfermo", "problema personal o del vehículo" y "exceso de pasajeros" están repartidas casi por igual (entre 6,644 y 6,777 casos cada una, de un total de 26,789 cancelaciones de conductor).

Esto tiene una implicación operativa importante: **no existe una sola palanca que resuelva el problema.** Atacar solo "exceso de pasajeros" con mejor comunicación de capacidad del vehículo, por ejemplo, dejaría sin tocar el 75% restante de las cancelaciones.

## Recomendación

Priorizar dos intervenciones que atacan más de una causa a la vez:

1. **Verificación de disponibilidad antes de la asignación** — atacaría directamente "problema personal o del vehículo" y reduciría fricciones que derivan en "problema relacionado con el cliente".
2. **Confirmación de número de pasajeros al momento de la reserva** — atacaría directamente "exceso de pasajeros" sin depender de que el conductor lo detecte en el sitio.

Estas dos causas juntas representan cerca de 50% de las cancelaciones de conductor (13,321 de 26,789 casos).

## Nota sobre calidad de datos

El CSV original contiene 1,233 booking IDs duplicados (0.8% del total). Se recomienda auditar el proceso de generación de IDs en el sistema de origen antes de usar este dataset para reportes financieros o de cumplimiento.

## Trade-offs

- Las calificaciones promedio de conductor y cliente son prácticamente idénticas entre todos los tipos de vehículo (~4.23 y ~4.40 respectivamente), por lo que no hay evidencia en este dataset de que algún tipo de vehículo tenga un problema de calidad de servicio distinto — el problema de cancelación no está segmentado por tipo de vehículo.
- Este análisis es de un solo año (2024) sin comparación interanual; no se puede afirmar si la tasa de cancelación está mejorando o empeorando en el tiempo.
