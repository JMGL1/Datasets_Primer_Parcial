# ============================================================
# explore_all.R
# Exploración básica (EDA) de los 9 datasets del primer parcial.
# Genera reporte con: dimensiones, tipos, estadísticas y NAs.
#
# Uso:
#   source("scripts/explore_all.R")
#   explore_all()          # EDA completo
#   check_datasets()       # Solo verifica archivos presentes
# ============================================================

# ── Paquetes necesarios ────────────────────────────────────
required_pkgs <- c("tidyverse", "skimr")

for (pkg in required_pkgs) {
  if (!requireNamespace(pkg, quietly = TRUE)) {
    message("Instalando: ", pkg)
    install.packages(pkg, repos = "https://cloud.r-project.org")
  }
}

suppressPackageStartupMessages({
  library(tidyverse)
  library(skimr)
})

# ── Rutas ─────────────────────────────────────────────────
BASE_PATH <- dirname(dirname(rstudioapi::getActiveDocumentContext()$path))
# Si no está en RStudio, usar directorio de trabajo:
if (!exists("BASE_PATH") || is.null(BASE_PATH) || BASE_PATH == "") {
  BASE_PATH <- getwd()
}
DATA_PATH <- file.path(BASE_PATH, "datasets")


# ── Configuración de datasets ──────────────────────────────
datasets_config <- list(
  "01_ames_housing" = list(
    name    = "Ames Housing",
    file    = "AmesHousing.csv",
    sep     = ",",
    target  = "SalePrice",
    task    = "Regresión"
  ),
  "02_mimic_iii" = list(
    name    = "MIMIC-III (demo)",
    file    = "PATIENTS.csv",
    sep     = ",",
    target  = NULL,
    task    = "Análisis clínico relacional"
  ),
  "03_nhanes" = list(
    name    = "NHANES",
    file    = "DEMO_J.csv",
    sep     = ",",
    target  = NULL,
    task    = "Salud pública"
  ),
  "04_bike_sharing" = list(
    name    = "Bike Sharing",
    file    = "hour.csv",
    sep     = ",",
    target  = "cnt",
    task    = "Regresión / Series de tiempo"
  ),
  "05_adult_census" = list(
    name    = "Adult Census Income",
    file    = "adult_train.csv",
    sep     = ", ",
    header  = FALSE,
    col_names = c("age", "workclass", "fnlwgt", "education", "education_num",
                  "marital_status", "occupation", "relationship", "race", "sex",
                  "capital_gain", "capital_loss", "hours_per_week",
                  "native_country", "income"),
    na_str  = c("?", " ?", "? "),
    target  = "income",
    task    = "Clasificación binaria"
  ),
  "06_credit_approval" = list(
    name    = "Credit Approval (UCI)",
    file    = "crx.data",
    sep     = ",",
    header  = FALSE,
    col_names = paste0("A", 1:16),
    na_str  = "?",
    target  = "A16",
    task    = "Clasificación binaria"
  ),
  "07_statlog_australian" = list(
    name    = "Statlog Australian Credit",
    file    = "australian.dat",
    sep     = " ",
    header  = FALSE,
    col_names = c(paste0("V", 1:14), "Class"),
    target  = "Class",
    task    = "Clasificación binaria"
  ),
  "08_breast_cancer_wisconsin" = list(
    name    = "Breast Cancer Wisconsin",
    file    = "breast_cancer.data",
    sep     = ",",
    header  = FALSE,
    col_names = c("ID", "Clump_Thickness", "Uniformity_Cell_Size",
                  "Uniformity_Cell_Shape", "Marginal_Adhesion",
                  "Single_Epi_Cell_Size", "Bare_Nuclei", "Bland_Chromatin",
                  "Normal_Nucleoli", "Mitoses", "Class"),
    na_str  = "?",
    target  = "Class",
    task    = "Clasificación binaria"
  ),
  "09_meningitis" = list(
    name    = "Meningitis (missing values)",
    file    = "meningitis.csv",
    sep     = ",",
    target  = NULL,
    task    = "Clasificación / Imputación"
  )
)


# ── Funciones auxiliares ───────────────────────────────────

sep_line <- function(title) {
  cat("\n", strrep("=", 70), "\n", sep = "")
  cat("  ", title, "\n", sep = "")
  cat(strrep("=", 70), "\n", sep = "")
}

load_dataset <- function(folder, cfg) {
  fpath <- file.path(DATA_PATH, folder, cfg$file)

  if (!file.exists(fpath)) return(NULL)

  kwargs <- list(
    file      = fpath,
    sep       = cfg$sep,
    encoding  = "UTF-8"
  )

  # Encabezado
  if (!is.null(cfg$header) && cfg$header == FALSE) {
    kwargs$header <- FALSE
  }

  # Leer con read.csv base
  tryCatch({
    df <- do.call(read.csv, kwargs)

    # Renombrar columnas si se especifican
    if (!is.null(cfg$col_names)) {
      if (ncol(df) == length(cfg$col_names)) {
        colnames(df) <- cfg$col_names
      }
    }

    # Reemplazar strings de NA
    if (!is.null(cfg$na_str)) {
      df <- df %>%
        mutate(across(where(is.character),
                      ~na_if(trimws(.), trimws(cfg$na_str[1]))))
    }

    return(as_tibble(df))
  }, error = function(e) {
    message("  ⚠  Error al leer ", cfg$file, ": ", e$message)
    return(NULL)
  })
}

describe_dataset <- function(folder, cfg) {
  sep_line(paste0("[", folder, "]  ", cfg$name))
  cat("  Tarea ML :", cfg$task, "\n")

  df <- load_dataset(folder, cfg)

  if (is.null(df)) {
    cat("  ❌  Archivo no encontrado:", cfg$file, "\n")
    cat("  → Revisa docs/download_guide.md\n")
    return(invisible(NULL))
  }

  # Dimensiones
  cat("\n  DIMENSIONES\n")
  cat("    Filas    :", format(nrow(df), big.mark = ","), "\n")
  cat("    Columnas :", ncol(df), "\n")

  # Tipos de datos
  cat("\n  TIPOS DE DATOS\n")
  tipos <- df %>% summarise(across(everything(), class)) %>%
    pivot_longer(everything(), names_to = "col", values_to = "tipo") %>%
    count(tipo, sort = TRUE)
  for (i in seq_len(nrow(tipos))) {
    cat("   ", sprintf("%-12s", tipos$tipo[i]), ":", tipos$n[i], "columna(s)\n")
  }

  # Variable objetivo
  if (!is.null(cfg$target) && cfg$target %in% names(df)) {
    tvar <- df[[cfg$target]]
    cat("\n  VARIABLE OBJETIVO →", cfg$target, "\n")

    if (is.numeric(tvar)) {
      cat("    Min    :", format(min(tvar, na.rm = TRUE), big.mark = ",", nsmall = 2), "\n")
      cat("    Media  :", format(mean(tvar, na.rm = TRUE), big.mark = ",", nsmall = 2), "\n")
      cat("    Mediana:", format(median(tvar, na.rm = TRUE), big.mark = ",", nsmall = 2), "\n")
      cat("    Max    :", format(max(tvar, na.rm = TRUE), big.mark = ",", nsmall = 2), "\n")
      cat("    Std    :", format(sd(tvar, na.rm = TRUE), big.mark = ",", nsmall = 2), "\n")
    } else {
      vc <- sort(table(tvar), decreasing = TRUE)
      cat("    Clases :\n")
      for (val in names(vc)) {
        cnt <- vc[[val]]
        pct <- round(cnt / nrow(df) * 100, 1)
        cat("     ", sprintf("%-22s", val), sprintf("%6s", format(cnt, big.mark = ",")),
            sprintf("(%.1f%%)", pct), "\n")
      }
    }
  }

  # Valores faltantes
  na_counts <- colSums(is.na(df))
  na_counts <- sort(na_counts[na_counts > 0], decreasing = TRUE)

  cat("\n  VALORES FALTANTES\n")
  if (length(na_counts) == 0) {
    cat("    ✅  Sin valores faltantes detectados\n")
  } else {
    cat("    Total columnas afectadas:", length(na_counts), "\n")
    cat("    Total celdas faltantes  :", format(sum(na_counts), big.mark = ","), "\n")
    top5 <- head(na_counts, 5)
    for (col in names(top5)) {
      n   <- top5[[col]]
      pct <- round(n / nrow(df) * 100, 1)
      cat("   ", sprintf("%-32s", col), sprintf("%6s", format(n, big.mark = ",")),
          sprintf("(%.1f%%)", pct), "\n")
    }
    if (length(na_counts) > 5) {
      cat("    ... y", length(na_counts) - 5, "columna(s) más\n")
    }
  }

  # Lista de columnas
  cat("\n  COLUMNAS (", ncol(df), ")\n", sep = "")
  for (col in names(df)) {
    dtype  <- class(df[[col]])[1]
    nuniq  <- n_distinct(df[[col]], na.rm = TRUE)
    mark   <- if (!is.null(cfg$target) && col == cfg$target) "  ← TARGET" else ""
    cat("   ", sprintf("%-35s", col), sprintf("%-12s", dtype),
        sprintf("%6d", nuniq), "valores únicos", mark, "\n")
  }

  invisible(df)
}


# ── Función principal ──────────────────────────────────────

#' Exploración básica de todos los datasets
#' @export
explore_all <- function() {
  cat("\n", strrep("█", 70), "\n", sep = "")
  cat("  EDA BÁSICO — 9 DATASETS PRIMER PARCIAL\n")
  cat(strrep("█", 70), "\n", sep = "")

  for (folder in names(datasets_config)) {
    describe_dataset(folder, datasets_config[[folder]])
  }

  sep_line("FIN DEL REPORTE")
  cat("  Consulta docs/dataset_summary.md para descripción detallada.\n\n")
}


#' Solo verifica que los archivos existan
#' @export
check_datasets <- function() {
  sep_line("VERIFICACIÓN DE ARCHIVOS")
  ok      <- 0
  missing <- 0

  for (folder in names(datasets_config)) {
    cfg   <- datasets_config[[folder]]
    fpath <- file.path(DATA_PATH, folder, cfg$file)
    found <- file.exists(fpath)
    status <- if (found) "✅" else "❌"
    if (found) ok <- ok + 1 else missing <- missing + 1
    cat(" ", status, sprintf("%-35s", folder), "—", cfg$name, "\n")
  }

  cat("\n  Resultado:", ok, "/ 9 datasets disponibles\n")
  if (missing > 0) {
    cat("  Descarga los faltantes con: docs/download_guide.md\n")
  }
  invisible(list(ok = ok, missing = missing))
}


# ── README de cada dataset (genera automáticamente) ────────

#' Genera README.md para cada carpeta de dataset
#' @export
generate_readmes <- function() {
  readme_data <- list(
    "01_ames_housing" = list(
      title = "Ames Housing Dataset",
      source = "Kaggle — https://www.kaggle.com/datasets/prevek18/ames-housing",
      rows = "2,930", cols = "82", task = "Regresión",
      target = "SalePrice",
      desc = "Precios de venta de viviendas en Ames, Iowa (2006-2010). Incluye 82 variables sobre características físicas y de calidad de cada propiedad.",
      missing = "Sí, en varias columnas de características del sótano y garaje.",
      notes = "Alternativa moderna al clásico Boston Housing. Ideal para feature engineering avanzado."
    ),
    "02_mimic_iii" = list(
      title = "MIMIC-III Clinical Database (demo)",
      source = "PhysioNet — https://physionet.org/content/mimiciii-demo/1.4/",
      rows = "Variable (múltiples tablas)", cols = "Variable", task = "Análisis clínico",
      target = "Mortalidad / duración de estancia",
      desc = "Base de datos clínica de pacientes en UCI del BIDMC. Contiene datos demográficos, diagnósticos, medicamentos, resultados de laboratorio y notas clínicas.",
      missing = "Sí, especialmente en variables de laboratorio y notas.",
      notes = "La versión demo tiene 100 pacientes. El dataset completo requiere registro en PhysioNet."
    ),
    "03_nhanes" = list(
      title = "NHANES — National Health and Nutrition Examination Survey",
      source = "CDC — https://www.cdc.gov/nchs/nhanes/index.html",
      rows = "~9,000 por ciclo", cols = "500+ (modular)", task = "Salud pública",
      target = "Variable según análisis",
      desc = "Encuesta continua del CDC que combina entrevistas y exámenes físicos. Organizada en módulos temáticos (demografía, nutrición, laboratorio, etc.).",
      missing = "Sí, variable según módulo.",
      notes = "Ciclo recomendado: 2017-2018. Archivos en formato XPT (SAS Transport)."
    ),
    "04_bike_sharing" = list(
      title = "Bike Sharing Dataset",
      source = "UCI ML Repository + Kaggle — https://archive.ics.uci.edu/ml/datasets/bike+sharing+dataset",
      rows = "17,389 (hour.csv)", cols = "16", task = "Regresión / Series temporales",
      target = "cnt (total de alquileres)",
      desc = "Registros horarios y diarios de alquiler de bicicletas del sistema Capital Bikeshare en Washington D.C. (2011-2012). Incluye variables climáticas y temporales.",
      missing = "No",
      notes = "Disponible en dos granularidades: por hora (hour.csv) y por día (day.csv)."
    ),
    "05_adult_census" = list(
      title = "Adult Census Income Dataset",
      source = "UCI ML Repository — https://archive.ics.uci.edu/ml/datasets/adult",
      rows = "48,842", cols = "15", task = "Clasificación binaria",
      target = "income (>50K / <=50K)",
      desc = "Datos del censo estadounidense de 1994. El objetivo es predecir si una persona tiene ingresos superiores a 50,000 USD anuales.",
      missing = "Sí, codificados como '?'",
      notes = "Sin encabezado en el archivo original. Ver adult.names para nombres de columnas."
    ),
    "06_credit_approval" = list(
      title = "Credit Approval Dataset",
      source = "UCI ML Repository — https://archive.ics.uci.edu/ml/datasets/credit+approval",
      rows = "690", cols = "16", task = "Clasificación binaria",
      target = "A16 (+ aprobado / - rechazado)",
      desc = "Solicitudes de tarjeta de crédito con variables anonimizadas por privacidad. Mezcla de atributos numéricos y categóricos.",
      missing = "Sí (~5%), codificados como '?'",
      notes = "Los nombres de variables están anonimizados (A1-A15). Bueno para practicar preprocesamiento mixto."
    ),
    "07_statlog_australian" = list(
      title = "Statlog Australian Credit Approval",
      source = "UCI ML Repository — https://archive.ics.uci.edu/ml/datasets/statlog+(australian+credit+approval)",
      rows = "690", cols = "15", task = "Clasificación binaria",
      target = "Class (0 rechazado / 1 aprobado)",
      desc = "Dataset de aprobación de crédito australiano del proyecto Statlog. Variables anonimizadas y codificadas numéricamente.",
      missing = "No declarados",
      notes = "Separado por espacios. 14 variables predictoras + 1 clase."
    ),
    "08_breast_cancer_wisconsin" = list(
      title = "Breast Cancer Wisconsin (Original)",
      source = "UCI ML Repository — https://archive.ics.uci.edu/ml/datasets/breast+cancer+wisconsin+(original)",
      rows = "699", cols = "11", task = "Clasificación binaria",
      target = "Class (2 benigno / 4 maligno)",
      desc = "Características de núcleos celulares en biopsias de mama evaluadas visualmente por el Dr. Wolberg (U. Wisconsin). Escala de 1 a 10 para cada característica.",
      missing = "Sí, 16 valores en Bare_Nuclei (codificados como '?')",
      notes = "Distribución: 65.5% benigno, 34.5% maligno. Clásico para SVM y regresión logística."
    ),
    "09_meningitis" = list(
      title = "Meningitis Dataset with Missing Values",
      source = "Kaggle — https://www.kaggle.com/datasets/chantest/meningitis-dataset-with-missing-values",
      rows = "~400", cols = "~20", task = "Clasificación / Imputación",
      target = "Diagnóstico de meningitis",
      desc = "Datos clínicos de pacientes con diagnóstico o sospecha de meningitis. Diseñado específicamente para practicar técnicas de imputación de valores faltantes.",
      missing = "Sí, alto porcentaje (por diseño)",
      notes = "Ideal para comparar métodos de imputación: media/moda, KNN, regresión, MICE."
    )
  )

  for (folder in names(readme_data)) {
    d     <- readme_data[[folder]]
    fdir  <- file.path(DATA_PATH, folder)
    if (!dir.exists(fdir)) dir.create(fdir, recursive = TRUE)
    fpath <- file.path(fdir, "README.md")

    content <- paste0(
      "# ", d$title, "\n\n",
      "## Información general\n\n",
      "| Campo | Detalle |\n",
      "|-------|---------|\n",
      "| **Fuente** | ", d$source, " |\n",
      "| **Filas** | ", d$rows, " |\n",
      "| **Columnas** | ", d$cols, " |\n",
      "| **Tarea ML** | ", d$task, " |\n",
      "| **Variable objetivo** | `", d$target, "` |\n",
      "| **Valores faltantes** | ", d$missing, " |\n\n",
      "## Descripción\n\n",
      d$desc, "\n\n",
      "## Notas\n\n",
      d$notes, "\n"
    )

    writeLines(content, fpath)
    cat("  ✅  README generado:", fpath, "\n")
  }
}

# ── Ejecución directa ──────────────────────────────────────
# Si el script se ejecuta directamente (no via source()), correr explore_all()
if (!interactive()) {
  explore_all()
}
