# NHANES — National Health and Nutrition Examination Survey

## Información general

| Campo | Detalle |
|-------|---------|
| **Fuente** | CDC — [Portal NHANES](https://www.cdc.gov/nchs/nhanes/index.html) |
| **Ciclo recomendado** | 2017–2018 |
| **Filas por ciclo** | ~9,000 participantes |
| **Columnas** | 500+ distribuidas en módulos |
| **Tarea ML** | Análisis de factores de riesgo / salud pública |
| **Formato** | XPT (SAS Transport) — convertir a CSV |
| **Valores faltantes** | Sí, variable por módulo |

## Descripción

Encuesta continua del CDC que combina entrevistas en el hogar y exámenes físicos. Diseñada para estimar el estado de salud y nutrición de la población civil no institucionalizada de EE.UU.

## Módulos principales (ciclo 2017-2018)

| Módulo | Archivo | Variables clave |
|--------|---------|-----------------|
| Demografía | DEMO_J.XPT | Edad, sexo, raza, ingresos, educación |
| Medidas corporales | BMX_J.XPT | Peso, talla, IMC, circunferencias |
| Presión arterial | BPX_J.XPT | PAS, PAD, pulso |
| Diabetes | DIQ_J.XPT | Diagnóstico, HbA1c, glucosa |
| Colesterol | TCHOL_J.XPT | Colesterol total |
| Alcohol | ALQ_J.XPT | Consumo y frecuencia |
| Tabaco | SMQ_J.XPT | Fumador actual/pasado |
| Actividad física | PAQ_J.XPT | Tipo e intensidad |

## Variables clave de DEMO_J

| Variable | Descripción |
|----------|-------------|
| SEQN | ID del participante — clave de unión entre módulos |
| RIDAGEYR | Edad en años |
| RIAGENDR | Sexo (1=masculino, 2=femenino) |
| RIDRETH3 | Raza/etnia |
| DMDEDUC2 | Nivel educativo |
| INDFMPIR | Índice pobreza-ingresos |
| WTINT2YR | Peso de muestreo para análisis ponderado |

## Cómo convertir XPT a CSV

**Python:**
```python
import pandas as pd
df = pd.read_sas("DEMO_J.XPT", format="xport", encoding="utf-8")
df.to_csv("DEMO_J.csv", index=False)
```

**R:**
```r
library(haven)
df <- read_xpt("DEMO_J.XPT")
write.csv(df, "DEMO_J.csv", row.names = FALSE)
```

## Notas para el examen

- Clave de unión entre módulos: SEQN
- Los análisis correctos requieren usar pesos de muestreo (WTINT2YR, WTMEC2YR)
- Ideal para: epidemiología, regresión logística, análisis de factores de riesgo
