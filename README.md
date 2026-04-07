# 📊 Datasets — Primer Parcial

Repositorio de datasets preparados para el examen de primer parcial. Contiene 9 conjuntos de datos de distintas fuentes (UCI, Kaggle, PhysioNet, CDC), listos para análisis exploratorio y modelado.

---

## 📁 Estructura del repositorio

```
datasets-primer-parcial/
│
├── datasets/
│   ├── 01_ames_housing/
│   ├── 02_mimic_iii/
│   ├── 03_nhanes/
│   ├── 04_bike_sharing/
│   ├── 05_adult_census/
│   ├── 06_credit_approval/
│   ├── 07_statlog_australian/
│   ├── 08_breast_cancer_wisconsin/
│   └── 09_meningitis/
│
├── scripts/
│   ├── explore_all.py
│   └── explore_all.R
│
└── docs/
    ├── download_guide.md
    └── dataset_summary.md
```

---

## 🗂️ Resumen de datasets

| # | Dataset | Fuente | Filas (aprox.) | Variables | Tarea principal |
|---|---------|--------|----------------|-----------|-----------------|
| 1 | Ames Housing | Kaggle | 2,930 | 82 | Regresión |
| 2 | MIMIC-III (demo) | PhysioNet | Variable | Múltiples tablas | Análisis clínico |
| 3 | NHANES | CDC | Variable por ciclo | 500+ | Salud pública |
| 4 | Bike Sharing | UCI / Kaggle | 17,389 | 16 | Regresión / Series temporales |
| 5 | Adult (Census Income) | UCI | 48,842 | 15 | Clasificación binaria |
| 6 | Credit Approval | UCI | 690 | 16 | Clasificación binaria |
| 7 | Statlog Australian Credit | UCI | 690 | 15 | Clasificación binaria |
| 8 | Breast Cancer Wisconsin | UCI | 699 | 11 | Clasificación binaria |
| 9 | Meningitis (missing values) | Kaggle | ~400 | ~20 | Clasificación / Imputación |

---

## ⚙️ Requisitos

### Python
```bash
pip install pandas numpy matplotlib seaborn scikit-learn jupyter
```

### R
```r
install.packages(c("tidyverse", "skimr", "DataExplorer", "ggplot2", "corrplot"))
```

---

## 🚀 Uso rápido

**Python:**
```bash
cd scripts/
python explore_all.py
```

**R:**
```r
source("scripts/explore_all.R")
```

---

## 📥 Descarga de datasets

Ver instrucciones detalladas en [`docs/download_guide.md`](docs/download_guide.md).

---

## 📝 Notas importantes

- **MIMIC-III completo** requiere registro y aprobación en PhysioNet. La versión demo está disponible sin registro.
- **NHANES** requiere seleccionar el ciclo de estudio. Se recomienda el ciclo 2017-2018.
- Los datasets de **UCI** se pueden descargar directamente sin registro.
- Los datasets de **Kaggle** requieren cuenta y CLI de Kaggle para descarga automatizada.

---

*Preparado para el examen de primer parcial — Análisis de Datos*
