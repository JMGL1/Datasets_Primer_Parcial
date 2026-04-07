# 🚀 Guía: Subir repositorio a GitHub

Instrucciones paso a paso para crear y subir el repositorio de datasets a GitHub.

---

## Paso 1 — Crear repositorio en GitHub

1. Ir a https://github.com y iniciar sesión
2. Hacer clic en **New repository** (botón verde)
3. Configurar:
   - **Nombre:** `datasets-primer-parcial`
   - **Descripción:** `Datasets preparados para el examen de primer parcial — Análisis de Datos`
   - **Visibilidad:** Public ✅ (para que el docente pueda verlo)
   - **NO** marcar "Initialize with README" (ya tienes uno)
4. Hacer clic en **Create repository**

---

## Paso 2 — Inicializar Git local

```bash
# Entrar a la carpeta del repositorio
cd datasets-primer-parcial/

# Inicializar git
git init

# Agregar todos los archivos
git add .

# Primer commit
git commit -m "feat: estructura inicial del repositorio con 9 datasets"
```

---

## Paso 3 — Conectar con GitHub y subir

```bash
# Conectar con tu repositorio remoto (reemplazar TU_USUARIO)
git remote add origin https://github.com/TU_USUARIO/datasets-primer-parcial.git

# Subir
git branch -M main
git push -u origin main
```

---

## Paso 4 — Descargar y agregar los datasets

Después de descargar cada dataset (ver `docs/download_guide.md`), agrega los archivos:

```bash
# Verificar que los archivos estén en las carpetas correctas
python scripts/explore_all.py --check

# Agregar y subir los datos
git add datasets/
git commit -m "data: agrego datasets descargados"
git push
```

---

## Paso 5 — Estructura final esperada en GitHub

```
datasets-primer-parcial/
├── README.md                          ← Portada del repo
├── .gitignore
├── datasets/
│   ├── 01_ames_housing/
│   │   ├── README.md
│   │   └── AmesHousing.csv
│   ├── 02_mimic_iii/
│   │   ├── README.md
│   │   ├── PATIENTS.csv
│   │   ├── ADMISSIONS.csv
│   │   └── ... (más tablas)
│   ├── 03_nhanes/
│   │   ├── README.md
│   │   └── DEMO_J.csv (u otros módulos)
│   ├── 04_bike_sharing/
│   │   ├── README.md
│   │   ├── hour.csv
│   │   └── day.csv
│   ├── 05_adult_census/
│   │   ├── README.md
│   │   ├── adult_train.csv
│   │   └── adult_test.csv
│   ├── 06_credit_approval/
│   │   ├── README.md
│   │   └── crx.data
│   ├── 07_statlog_australian/
│   │   ├── README.md
│   │   └── australian.dat
│   ├── 08_breast_cancer_wisconsin/
│   │   ├── README.md
│   │   └── breast_cancer.data
│   └── 09_meningitis/
│       ├── README.md
│       └── meningitis.csv
├── scripts/
│   ├── explore_all.py
│   └── explore_all.R
└── docs/
    ├── download_guide.md
    └── dataset_summary.md
```

---

## Comandos útiles de Git

```bash
# Ver estado de archivos
git status

# Ver historial de commits
git log --oneline

# Actualizar después de cambios
git add .
git commit -m "update: descripción del cambio"
git push

# Si un archivo es demasiado grande para GitHub (>100MB)
# usar Git LFS o no incluirlo (solo el README del dataset)
git lfs track "*.csv"
git add .gitattributes
```

---

## ⚠️ Límites de GitHub

| Límite | Valor |
|--------|-------|
| Tamaño máximo por archivo | 100 MB |
| Advertencia de tamaño | 50 MB |
| Recomendado para archivos grandes | Git LFS |

**Datasets que pueden superar el límite:**
- MIMIC-III `CHARTEVENTS.csv` (~760,000 filas) → usar Git LFS o subir solo la versión demo
- NHANES módulos combinados → subir por módulos separados
- Adult Census (48,842 filas × 15 cols) → pequeño, sin problema

---

## ✅ Checklist final antes de entregar

- [ ] Repositorio público en GitHub
- [ ] README principal completo con tabla resumen
- [ ] Cada dataset tiene su carpeta y su README.md
- [ ] Scripts `explore_all.py` y `explore_all.R` funcionales
- [ ] `docs/download_guide.md` con instrucciones claras
- [ ] `docs/dataset_summary.md` con descripción detallada
- [ ] `.gitignore` incluido
- [ ] Todos los datasets descargados y presentes en las carpetas
