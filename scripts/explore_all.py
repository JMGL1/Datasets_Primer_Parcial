"""
explore_all.py
==============
Exploración básica (EDA) de los 9 datasets del primer parcial.
Genera un reporte de texto con: forma, tipos de datos, estadísticas
descriptivas y conteo de valores faltantes para cada dataset.

Uso:
    python explore_all.py           # Exploración completa
    python explore_all.py --check   # Solo verifica que los archivos existen
"""

import os
import sys
import pandas as pd
import numpy as np

# ──────────────────────────────────────────────
# Configuración de rutas
# ──────────────────────────────────────────────
BASE = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
DATA = os.path.join(BASE, "datasets")

DATASETS_CONFIG = {
    "01_ames_housing": {
        "name": "Ames Housing",
        "files": ["AmesHousing.csv"],
        "sep": ",",
        "target": "SalePrice",
        "task": "Regresión",
    },
    "02_mimic_iii": {
        "name": "MIMIC-III (demo)",
        "files": ["PATIENTS.csv", "ADMISSIONS.csv", "DIAGNOSES_ICD.csv"],
        "sep": ",",
        "target": None,
        "task": "Análisis clínico relacional",
    },
    "03_nhanes": {
        "name": "NHANES",
        "files": ["DEMO_J.csv"],          # después de convertir .XPT
        "sep": ",",
        "target": None,
        "task": "Salud pública",
    },
    "04_bike_sharing": {
        "name": "Bike Sharing",
        "files": ["hour.csv"],
        "sep": ",",
        "target": "cnt",
        "task": "Regresión / Series de tiempo",
    },
    "05_adult_census": {
        "name": "Adult Census Income",
        "files": ["adult_train.csv"],
        "sep": ", ",
        "header": None,
        "names": [
            "age", "workclass", "fnlwgt", "education", "education_num",
            "marital_status", "occupation", "relationship", "race", "sex",
            "capital_gain", "capital_loss", "hours_per_week",
            "native_country", "income"
        ],
        "target": "income",
        "task": "Clasificación binaria",
    },
    "06_credit_approval": {
        "name": "Credit Approval (UCI)",
        "files": ["crx.data"],
        "sep": ",",
        "header": None,
        "names": [f"A{i}" for i in range(1, 17)],
        "na_values": ["?"],
        "target": "A16",
        "task": "Clasificación binaria",
    },
    "07_statlog_australian": {
        "name": "Statlog Australian Credit",
        "files": ["australian.dat"],
        "sep": " ",
        "header": None,
        "names": [f"V{i}" for i in range(1, 15)] + ["Class"],
        "target": "Class",
        "task": "Clasificación binaria",
    },
    "08_breast_cancer_wisconsin": {
        "name": "Breast Cancer Wisconsin",
        "files": ["breast_cancer.data"],
        "sep": ",",
        "header": None,
        "names": [
            "ID", "Clump_Thickness", "Uniformity_Cell_Size",
            "Uniformity_Cell_Shape", "Marginal_Adhesion",
            "Single_Epi_Cell_Size", "Bare_Nuclei", "Bland_Chromatin",
            "Normal_Nucleoli", "Mitoses", "Class"
        ],
        "na_values": ["?"],
        "target": "Class",
        "task": "Clasificación binaria",
    },
    "09_meningitis": {
        "name": "Meningitis (missing values)",
        "files": ["meningitis.csv"],
        "sep": ",",
        "target": None,
        "task": "Clasificación / Imputación",
    },
}


# ──────────────────────────────────────────────
# Funciones auxiliares
# ──────────────────────────────────────────────

def separator(title: str) -> None:
    width = 70
    print("\n" + "=" * width)
    print(f"  {title}")
    print("=" * width)


def load_dataset(folder: str, cfg: dict) -> pd.DataFrame | None:
    """Intenta cargar el primer archivo disponible de la configuración."""
    path = os.path.join(DATA, folder)
    for fname in cfg["files"]:
        fpath = os.path.join(path, fname)
        if os.path.exists(fpath):
            kwargs = {
                "sep": cfg.get("sep", ","),
                "encoding": "utf-8",
                "low_memory": False,
            }
            if "header" in cfg:
                kwargs["header"] = cfg["header"]
            if "names" in cfg:
                kwargs["names"] = cfg["names"]
            if "na_values" in cfg:
                kwargs["na_values"] = cfg["na_values"]
            try:
                return pd.read_csv(fpath, **kwargs)
            except Exception as e:
                print(f"  ⚠  Error al leer {fname}: {e}")
    return None


def describe_dataset(folder: str, cfg: dict) -> None:
    """Imprime descripción básica de un dataset."""
    separator(f"[{folder}] {cfg['name']}")
    print(f"  Tarea ML : {cfg['task']}")

    df = load_dataset(folder, cfg)

    if df is None:
        print("  ❌  Archivo(s) no encontrado(s). Revisa docs/download_guide.md")
        return

    print(f"\n  DIMENSIONES")
    print(f"    Filas      : {df.shape[0]:,}")
    print(f"    Columnas   : {df.shape[1]:,}")

    # Tipos de datos
    tipos = df.dtypes.value_counts()
    print(f"\n  TIPOS DE DATOS")
    for dtype, count in tipos.items():
        print(f"    {str(dtype):<12} : {count} columna(s)")

    # Variables objetivo
    if cfg.get("target") and cfg["target"] in df.columns:
        target = cfg["target"]
        print(f"\n  VARIABLE OBJETIVO  →  '{target}'")
        if df[target].dtype in [np.float64, np.int64]:
            print(f"    Min    : {df[target].min():>12,.2f}")
            print(f"    Media  : {df[target].mean():>12,.2f}")
            print(f"    Mediana: {df[target].median():>12,.2f}")
            print(f"    Max    : {df[target].max():>12,.2f}")
            print(f"    Std    : {df[target].std():>12,.2f}")
        else:
            vc = df[target].value_counts()
            print(f"    Clases :")
            for val, cnt in vc.items():
                pct = cnt / len(df) * 100
                print(f"      {str(val):<20} {cnt:>6,}  ({pct:.1f}%)")

    # Valores faltantes
    missing = df.isnull().sum()
    missing = missing[missing > 0].sort_values(ascending=False)
    print(f"\n  VALORES FALTANTES")
    if missing.empty:
        print("    ✅  Sin valores faltantes detectados")
    else:
        print(f"    Total columnas afectadas: {len(missing)}")
        print(f"    Total celdas faltantes  : {missing.sum():,}")
        top = missing.head(5)
        for col, n in top.items():
            pct = n / len(df) * 100
            print(f"    {str(col):<30} {n:>6,}  ({pct:.1f}%)")
        if len(missing) > 5:
            print(f"    ... y {len(missing) - 5} columna(s) más")

    # Columnas
    print(f"\n  COLUMNAS ({df.shape[1]})")
    for col in df.columns:
        dtype = str(df[col].dtype)
        nuniq = df[col].nunique()
        mark = " ← TARGET" if col == cfg.get("target") else ""
        print(f"    {col:<35} {dtype:<10} {nuniq:>6} valores únicos{mark}")


def check_all() -> None:
    """Verifica presencia de archivos sin cargarlos."""
    separator("VERIFICACIÓN DE ARCHIVOS")
    ok = 0
    missing = 0
    for folder, cfg in DATASETS_CONFIG.items():
        path = os.path.join(DATA, folder)
        found = any(
            os.path.exists(os.path.join(path, f))
            for f in cfg["files"]
        )
        status = "✅" if found else "❌"
        if found:
            ok += 1
        else:
            missing += 1
        print(f"  {status}  {folder:<35} — {cfg['name']}")
    print(f"\n  Resultado: {ok}/9 datasets disponibles")
    if missing > 0:
        print(f"  Descarga los faltantes con: docs/download_guide.md")


# ──────────────────────────────────────────────
# Main
# ──────────────────────────────────────────────

def main():
    if "--check" in sys.argv:
        check_all()
        return

    print("\n" + "█" * 70)
    print("  EDA BÁSICO — 9 DATASETS PRIMER PARCIAL")
    print("█" * 70)

    for folder, cfg in DATASETS_CONFIG.items():
        describe_dataset(folder, cfg)

    separator("FIN DEL REPORTE")
    print("  Consulta docs/dataset_summary.md para descripción detallada.")
    print("  Ejecuta con --check para verificar archivos disponibles.\n")


if __name__ == "__main__":
    main()
