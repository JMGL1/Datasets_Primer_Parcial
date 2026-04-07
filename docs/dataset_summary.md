# 📋 Resumen comparativo de datasets

## Tabla general

| # | Dataset | Filas | Variables | Tipo vars. | Valores faltantes | Tarea ML | Dificultad |
|---|---------|-------|-----------|------------|-------------------|----------|------------|
| 1 | Ames Housing | 2,930 | 82 | Num + Cat | Sí (algunos) | Regresión | Media |
| 2 | MIMIC-III demo | Variable | Múltiples tablas | Num + Cat + Texto | Sí (muchos) | Clínico | Alta |
| 3 | NHANES | ~9,000/ciclo | 500+ (modular) | Num + Cat | Sí | Salud pública | Media-Alta |
| 4 | Bike Sharing (hour) | 17,389 | 16 | Num + Cat | No | Regresión | Baja |
| 5 | Adult Census | 48,842 | 15 | Num + Cat | Sí (?) | Clasificación | Baja |
| 6 | Credit Approval | 690 | 16 | Num + Cat | Sí | Clasificación | Media |
| 7 | Statlog Australian | 690 | 15 | Num + Cat | No | Clasificación | Baja |
| 8 | Breast Cancer WI | 699 | 11 | Numérico | Sí (16 casos) | Clasificación | Baja |
| 9 | Meningitis | ~400 | ~20 | Num + Cat | Sí (diseño) | Clasificación | Media |

---

## Detalle por dataset

### 1. Ames Housing Dataset
- **Origen:** Compilado por Dean De Cock (2011), Iowa State University
- **Descripción:** Datos de ventas de viviendas en Ames, Iowa (2006–2010). Alternativa moderna al dataset Boston Housing.
- **Variable objetivo:** `SalePrice` (precio de venta en USD)
- **Variables clave:** `GrLivArea`, `OverallQual`, `YearBuilt`, `TotalBsmtSF`, `GarageCars`, `Neighborhood`
- **Tipos:** 23 numéricas continuas, 23 numéricas discretas, 23 nominales, 23 ordinales
- **Uso típico:** Regresión, feature engineering, manejo de categorías con muchos niveles

---

### 2. MIMIC-III (Medical Information Mart for Intensive Care III)
- **Origen:** Beth Israel Deaconess Medical Center / MIT (2001–2012)
- **Descripción:** Base de datos clínica desidentificada de pacientes en Unidad de Cuidados Intensivos (UCI)
- **Tablas principales:**

| Tabla | Filas (demo) | Descripción |
|-------|-------------|-------------|
| PATIENTS | 100 | Datos demográficos |
| ADMISSIONS | 129 | Ingresos hospitalarios |
| DIAGNOSES_ICD | ~1,300 | Diagnósticos CIE-9 |
| LABEVENTS | ~97,000 | Resultados de laboratorio |
| PRESCRIPTIONS | ~15,000 | Medicamentos recetados |
| NOTEEVENTS | ~2,000 | Notas clínicas (texto libre) |

- **Variable objetivo:** Mortalidad, duración de estancia, diagnóstico
- **Uso típico:** Análisis de supervivencia, NLP clínico, predicción de mortalidad

---

### 3. NHANES (National Health and Nutrition Examination Survey)
- **Origen:** CDC — National Center for Health Statistics
- **Descripción:** Encuesta continua combinando entrevistas y examen físico de la población estadounidense
- **Organización:** Ciclos bianuales. Cada ciclo tiene módulos separados en archivos `.XPT`
- **Módulos principales:**

| Módulo | Descripción | Variables típicas |
|--------|-------------|-------------------|
| DEMO | Demografía | Edad, sexo, raza, ingresos |
| BMX | Medidas corporales | Peso, talla, IMC, circunferencias |
| BPX | Presión arterial | PAS, PAD, pulso |
| DIQ | Diabetes | Diagnóstico, HbA1c |
| ALQ | Alcohol | Consumo, frecuencia |
| SMQ | Tabaco | Fumador actual/pasado |

- **Uso típico:** Epidemiología, análisis de factores de riesgo, modelos de salud pública

---

### 4. Bike Sharing Dataset
- **Origen:** UCI ML Repository — Capital Bikeshare, Washington D.C. (2011–2012)
- **Descripción:** Demanda de alquiler de bicicletas por hora y por día, con condiciones climáticas
- **Variable objetivo:** `cnt` (total de alquileres = `casual` + `registered`)
- **Variables clave:**

| Variable | Tipo | Descripción |
|----------|------|-------------|
| `season` | Categórica | 1=Primavera, 2=Verano, 3=Otoño, 4=Invierno |
| `hr` | Numérica | Hora del día (0–23) |
| `holiday` | Binaria | Día festivo |
| `workingday` | Binaria | Día laborable |
| `weathersit` | Categórica | Condición climática (1–4) |
| `temp` | Numérica | Temperatura normalizada |
| `hum` | Numérica | Humedad normalizada |
| `windspeed` | Numérica | Velocidad del viento normalizada |
| `cnt` | Numérica | Total de alquileres (objetivo) |

- **Uso típico:** Regresión, series de tiempo, análisis de estacionalidad

---

### 5. Adult (Census Income) Dataset
- **Origen:** UCI ML Repository — US Census Bureau (1994)
- **Descripción:** Datos del censo para predecir si un individuo gana más o menos de 50K USD/año
- **Variable objetivo:** `income` (`>50K` ó `<=50K`)
- **Variables:**

| Variable | Tipo | Descripción |
|----------|------|-------------|
| `age` | Numérica | Edad |
| `workclass` | Categórica | Tipo de empleador |
| `fnlwgt` | Numérica | Peso final (ponderación censal) |
| `education` | Categórica | Nivel educativo |
| `education-num` | Numérica | Años de educación |
| `marital-status` | Categórica | Estado civil |
| `occupation` | Categórica | Ocupación |
| `relationship` | Categórica | Relación familiar |
| `race` | Categórica | Raza |
| `sex` | Categórica | Sexo |
| `capital-gain` | Numérica | Ganancia de capital |
| `capital-loss` | Numérica | Pérdida de capital |
| `hours-per-week` | Numérica | Horas trabajadas/semana |
| `native-country` | Categórica | País de origen |
| `income` | Binaria | **Variable objetivo** |

- **Uso típico:** Clasificación, análisis de sesgo (bias), árboles de decisión

---

### 6. Credit Approval Dataset (UCI)
- **Origen:** UCI ML Repository (confidencial — institución financiera)
- **Descripción:** Solicitudes de tarjeta de crédito. Variables anonimizadas por privacidad
- **Variable objetivo:** `A16` (`+` = aprobado, `-` = rechazado)
- **Variables:** A1–A15 (mezcla de numéricas y categóricas, nombres protegidos)
- **Valores faltantes:** `?` representa datos ausentes (~5% del dataset)
- **Uso típico:** Clasificación binaria, preprocesamiento de categorías mixtas

---

### 7. Statlog Australian Credit Approval
- **Origen:** UCI ML Repository (Statlog project)
- **Descripción:** Similar al dataset Credit Approval pero con origen australiano. Variables igualmente anonimizadas
- **Variable objetivo:** `Class` (0 = rechazado, 1 = aprobado)
- **Variables:** 6 numéricas, 8 categóricas (codificadas numéricamente) + clase
- **Sin valores faltantes declarados**
- **Uso típico:** Clasificación, comparación con Credit Approval UCI

---

### 8. Breast Cancer Wisconsin (Original)
- **Origen:** UCI ML Repository — Dr. William H. Wolberg, U. Wisconsin (1990s)
- **Descripción:** Características de núcleos celulares en biopsia de mama evaluadas visualmente
- **Variable objetivo:** `Class` (2 = benigno, 4 = maligno)
- **Variables:**

| Variable | Rango | Descripción |
|----------|-------|-------------|
| `Clump_Thickness` | 1–10 | Grosor del cúmulo |
| `Uniformity_Cell_Size` | 1–10 | Uniformidad de tamaño celular |
| `Uniformity_Cell_Shape` | 1–10 | Uniformidad de forma celular |
| `Marginal_Adhesion` | 1–10 | Adhesión marginal |
| `Single_Epi_Cell_Size` | 1–10 | Tamaño de celda epitelial |
| `Bare_Nuclei` | 1–10 | Núcleos desnudos (**16 valores faltantes**) |
| `Bland_Chromatin` | 1–10 | Cromatina suave |
| `Normal_Nucleoli` | 1–10 | Nucléolos normales |
| `Mitoses` | 1–10 | Mitosis |

- **Distribución de clases:** 65.5% benigno, 34.5% maligno
- **Uso típico:** Clasificación, manejo de outliers, SVM, regresión logística

---

### 9. Meningitis Dataset with Missing Values
- **Origen:** Kaggle (datos clínicos reales desidentificados)
- **Descripción:** Datos de pacientes con diagnóstico o sospecha de meningitis. Diseñado para practicar técnicas de imputación
- **Variable objetivo:** Tipo de meningitis o diagnóstico final
- **Características especiales:**
  - Alto porcentaje de valores faltantes (por diseño, para entrenar imputación)
  - Variables clínicas: síntomas, signos, resultados de LCR (líquido cefalorraquídeo)
- **Uso típico:** Imputación de datos, clasificación multiclase, análisis clínico

---

## Comparativa de características para el examen

| Característica | Mejor dataset |
|---------------|---------------|
| Más filas | Adult Census (48,842) |
| Más variables | NHANES (500+) |
| Más valores faltantes (diseñados) | Meningitis |
| Más complejo estructuralmente | MIMIC-III (relacional) |
| Más limpio para comenzar | Bike Sharing, Statlog |
| Mejor para regresión | Ames Housing, Bike Sharing |
| Mejor para clasificación binaria | Breast Cancer WI, Credit Approval |
| Texto libre | MIMIC-III (NOTEEVENTS) |
| Series temporales | Bike Sharing |
