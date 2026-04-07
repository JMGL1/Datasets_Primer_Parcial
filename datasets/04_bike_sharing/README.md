# Bike Sharing Dataset

## Información general

| Campo | Detalle |
|-------|---------|
| **Fuente** | UCI ML Repository + Kaggle |
| **Origen** | Capital Bikeshare, Washington D.C. (2011–2012) |
| **Filas** | 17,389 (hour.csv) / 731 (day.csv) |
| **Columnas** | 16 |
| **Tarea ML** | Regresión / Series de tiempo |
| **Variable objetivo** | cnt (total de alquileres) |
| **Valores faltantes** | No |

## Variables

| Variable | Tipo | Descripción |
|----------|------|-------------|
| instant | Numérica | Índice del registro |
| dteday | Fecha | Fecha |
| season | Categórica 1-4 | Estación del año |
| yr | Binaria 0/1 | Año (0=2011, 1=2012) |
| mnth | Numérica 1-12 | Mes |
| hr | Numérica 0-23 | Hora (solo en hour.csv) |
| holiday | Binaria | Día festivo |
| weekday | Numérica 0-6 | Día de la semana |
| workingday | Binaria | Día laborable |
| weathersit | Categórica 1-4 | Condición climática |
| temp | Numérica 0-1 | Temperatura normalizada |
| atemp | Numérica 0-1 | Sensación térmica normalizada |
| hum | Numérica 0-1 | Humedad normalizada |
| windspeed | Numérica 0-1 | Velocidad del viento normalizada |
| casual | Numérica | Usuarios ocasionales |
| registered | Numérica | Usuarios registrados |
| cnt | Numérica | Total alquileres — OBJETIVO |

## Notas para el examen

- Sin valores faltantes — ideal para comenzar rápido
- Fuerte estacionalidad diaria y anual
- Ideal para: regresión, Random Forest, ARIMA/SARIMA
