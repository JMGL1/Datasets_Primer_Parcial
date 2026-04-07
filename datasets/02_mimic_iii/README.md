# MIMIC-III Clinical Database (Demo)

## Información general

| Campo | Detalle |
|-------|---------|
| **Fuente** | PhysioNet — [mimiciii-demo/1.4](https://physionet.org/content/mimiciii-demo/1.4/) |
| **Origen** | Beth Israel Deaconess Medical Center / MIT (2001–2012) |
| **Tablas** | 26 tablas CSV relacionales |
| **Pacientes (demo)** | 100 |
| **Tarea ML** | Predicción de mortalidad / análisis clínico |
| **Variable objetivo** | `EXPIRE_FLAG` (mortalidad) / `LOS` (días en UCI) |
| **Valores faltantes** | Sí, especialmente en laboratorio y notas clínicas |

## Descripción

Base de datos clínica desidentificada de pacientes adultos internados en Unidad de Cuidados Intensivos (UCI). La versión demo contiene 100 pacientes seleccionados. El dataset completo (~38,000 pacientes) requiere registro y aprobación en PhysioNet.

## Tablas principales

| Tabla | Filas (demo) | Descripción |
|-------|-------------|-------------|
| `PATIENTS.csv` | 100 | Demografía: sexo, fecha de nac./muerte |
| `ADMISSIONS.csv` | 129 | Ingresos: tipo, diagnóstico de admisión |
| `DIAGNOSES_ICD.csv` | ~1,300 | Diagnósticos codificados (CIE-9) |
| `LABEVENTS.csv` | ~97,000 | Resultados de laboratorio con timestamps |
| `PRESCRIPTIONS.csv` | ~15,000 | Medicamentos y dosis |
| `NOTEEVENTS.csv` | ~2,000 | Notas clínicas en texto libre |
| `ICUSTAYS.csv` | 136 | Estancias en UCI |
| `CHARTEVENTS.csv` | ~760,000 | Signos vitales y observaciones |

## Variables clave

| Variable | Tabla | Descripción |
|----------|-------|-------------|
| `SUBJECT_ID` | Todas | ID único del paciente |
| `HADM_ID` | ADMISSIONS | ID de hospitalización |
| `ICUSTAY_ID` | ICUSTAYS | ID de estancia en UCI |
| `EXPIRE_FLAG` | ADMISSIONS | Mortalidad hospitalaria (0/1) — **objetivo** |
| `LOS` | ICUSTAYS | Duración de estancia en UCI (días) |
| `DIAGNOSIS` | ADMISSIONS | Diagnóstico de ingreso (texto libre) |
| `ICD9_CODE` | DIAGNOSES_ICD | Código diagnóstico CIE-9 |

## Notas para el examen

- Dataset **relacional**: se necesita hacer JOINs entre tablas usando `SUBJECT_ID` y `HADM_ID`
- `NOTEEVENTS` contiene texto clínico → útil para tareas de NLP
- Requiere entender el modelo de datos antes de extraer características
- Para el examen se recomienda trabajar primero con `PATIENTS` + `ADMISSIONS` + `DIAGNOSES_ICD`
