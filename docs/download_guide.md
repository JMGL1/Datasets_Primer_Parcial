# 📥 Guía de descarga de datasets

Instrucciones paso a paso para descargar cada uno de los 9 datasets del parcial.

---

## 1. Ames Housing Dataset

**Fuente:** Kaggle  
**Tarea:** Regresión (predicción de precios de vivienda)

### Opción A — Manual
1. Ir a: https://www.kaggle.com/datasets/prevek18/ames-housing
2. Iniciar sesión en Kaggle
3. Hacer clic en **Download**
4. Descomprimir y colocar en `datasets/01_ames_housing/`

### Opción B — Kaggle CLI
```bash
pip install kaggle
kaggle datasets download -d prevek18/ames-housing
unzip ames-housing.zip -d datasets/01_ames_housing/
```

**Archivos esperados:**
- `AmesHousing.csv` ó `train.csv` + `test.csv`

---

## 2. MIMIC-III (Medical Information Mart for Intensive Care)

**Fuente:** PhysioNet  
**Tarea:** Análisis clínico (UCI hospitalaria)

### Versión DEMO (sin registro)
1. Ir a: https://physionet.org/content/mimiciii-demo/1.4/
2. Hacer clic en **Files** y descargar los `.csv` individuales
3. Colocar todos los archivos en `datasets/02_mimic_iii/`

### Versión completa (requiere registro)
1. Crear cuenta en: https://physionet.org/register/
2. Completar el curso CITI "Data or Specimens Only Research"
3. Solicitar acceso a MIMIC-III en PhysioNet
4. Una vez aprobado (puede tardar días):
```bash
wget -r -N -c -np --user TU_USUARIO --ask-password \
  https://physionet.org/files/mimiciii/1.4/
```

**Archivos clave (demo):**
- `PATIENTS.csv`, `ADMISSIONS.csv`, `DIAGNOSES_ICD.csv`
- `LABEVENTS.csv`, `PRESCRIPTIONS.csv`, `NOTEEVENTS.csv`

---

## 3. NHANES (National Health and Nutrition Examination Survey)

**Fuente:** CDC  
**Tarea:** Análisis de salud pública

### Descarga manual (ciclo recomendado: 2017-2018)
1. Ir a: https://www.cdc.gov/nchs/nhanes/search/datapage.aspx
2. Seleccionar ciclo **2017-2018**
3. Descargar los módulos de interés (formato `.XPT` — SAS Transport):

| Módulo | Archivo | Descripción |
|--------|---------|-------------|
| Demografía | DEMO_J.XPT | Edad, sexo, raza, ingresos |
| Examen físico | BMX_J.XPT | Peso, talla, IMC |
| Laboratorio | BPX_J.XPT | Presión arterial |
| Cuestionario | DIQ_J.XPT | Diabetes |

### Descarga programática en R
```r
library(nhanesA)
demo  <- nhanes("DEMO_J")
bmx   <- nhanes("BMX_J")
```

### Descarga programática en Python
```python
import pandas as pd
url_base = "https://wwwn.cdc.gov/Nchs/Nhanes/2017-2018/"
demo = pd.read_sas(url_base + "DEMO_J.XPT", format='xport', encoding='utf-8')
```

**Colocar archivos en:** `datasets/03_nhanes/`

---

## 4. Bike Sharing Dataset

**Fuente:** UCI Machine Learning Repository / Kaggle  
**Tarea:** Regresión, series de tiempo

### Opción A — UCI (recomendado)
1. Ir a: https://archive.ics.uci.edu/ml/datasets/bike+sharing+dataset
2. Hacer clic en **Download**
3. Descomprimir en `datasets/04_bike_sharing/`

### Opción B — Kaggle
```bash
kaggle competitions download -c bike-sharing-demand
unzip bike-sharing-demand.zip -d datasets/04_bike_sharing/
```

**Archivos esperados:**
- `hour.csv` — registros por hora (17,389 filas)
- `day.csv` — registros por día (731 filas)

---

## 5. Adult (Census Income) — UCI

**Fuente:** UCI Machine Learning Repository  
**Tarea:** Clasificación binaria (ingreso > 50K ó ≤ 50K)

### Descarga directa
```bash
# Datos de entrenamiento
wget https://archive.ics.uci.edu/ml/machine-learning-databases/adult/adult.data \
  -O datasets/05_adult_census/adult_train.csv

# Datos de prueba
wget https://archive.ics.uci.edu/ml/machine-learning-databases/adult/adult.test \
  -O datasets/05_adult_census/adult_test.csv

# Descripción de variables
wget https://archive.ics.uci.edu/ml/machine-learning-databases/adult/adult.names \
  -O datasets/05_adult_census/adult.names
```

**Nota:** Los archivos NO tienen encabezado. Ver `adult.names` para los nombres de columnas.

---

## 6. Credit Approval — UCI

**Fuente:** UCI Machine Learning Repository  
**Tarea:** Clasificación binaria (aprobación de crédito)

### Descarga directa
```bash
wget https://archive.ics.uci.edu/ml/machine-learning-databases/credit-screening/crx.data \
  -O datasets/06_credit_approval/crx.data

wget https://archive.ics.uci.edu/ml/machine-learning-databases/credit-screening/crx.names \
  -O datasets/06_credit_approval/crx.names
```

**Nota:** Los nombres de variables están anonimizados (A1, A2, ... A16) por confidencialidad.

---

## 7. Statlog Australian Credit Approval — UCI

**Fuente:** UCI Machine Learning Repository  
**Tarea:** Clasificación binaria

### Descarga directa
```bash
wget https://archive.ics.uci.edu/ml/machine-learning-databases/statlog/australian/australian.dat \
  -O datasets/07_statlog_australian/australian.dat
```

**Nota:** Archivo separado por espacios, sin encabezado. 15 variables + clase.

---

## 8. Breast Cancer Wisconsin (Original) — UCI

**Fuente:** UCI Machine Learning Repository  
**Tarea:** Clasificación binaria (benigno vs maligno)

### Descarga directa
```bash
wget https://archive.ics.uci.edu/ml/machine-learning-databases/breast-cancer-wisconsin/breast-cancer-wisconsin.data \
  -O datasets/08_breast_cancer_wisconsin/breast_cancer.data

wget https://archive.ics.uci.edu/ml/machine-learning-databases/breast-cancer-wisconsin/breast-cancer-wisconsin.names \
  -O datasets/08_breast_cancer_wisconsin/breast_cancer.names
```

---

## 9. Meningitis Dataset with Missing Values — Kaggle

**Fuente:** Kaggle  
**Tarea:** Clasificación + manejo de valores faltantes

### Kaggle CLI
```bash
kaggle datasets download -d chantest/meningitis-dataset-with-missing-values
unzip meningitis-dataset-with-missing-values.zip \
  -d datasets/09_meningitis/
```

### Manual
1. Ir a: https://www.kaggle.com/datasets/chantest/meningitis-dataset-with-missing-values
2. Descargar y colocar en `datasets/09_meningitis/`

---

## ✅ Verificación de descargas

Después de descargar todos los datasets, ejecuta:

```bash
python scripts/explore_all.py --check
```
ó en R:
```r
source("scripts/explore_all.R")
check_datasets()
```

Esto verificará que todos los archivos estén presentes y mostrará un resumen básico de cada uno.
