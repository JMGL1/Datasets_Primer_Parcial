# Breast Cancer Wisconsin (Original)

## Información general

| Campo | Detalle |
|-------|---------|
| **Fuente** | UCI ML Repository — Breast Cancer Wisconsin |
| **Origen** | Dr. William H. Wolberg, University of Wisconsin |
| **Filas** | 699 |
| **Columnas** | 11 (+ ID) |
| **Tarea ML** | Clasificación binaria |
| **Variable objetivo** | Class (2 = benigno, 4 = maligno) |
| **Valores faltantes** | Sí — 16 casos en Bare_Nuclei (codificados como ?) |

## Variables

| Variable | Rango | Descripción |
|----------|-------|-------------|
| ID | — | Eliminar del análisis |
| Clump_Thickness | 1-10 | Grosor del cúmulo |
| Uniformity_Cell_Size | 1-10 | Uniformidad de tamaño |
| Uniformity_Cell_Shape | 1-10 | Uniformidad de forma |
| Marginal_Adhesion | 1-10 | Adhesión marginal |
| Single_Epi_Cell_Size | 1-10 | Tamaño de célula epitelial |
| Bare_Nuclei | 1-10 | Núcleos desnudos (16 faltantes) |
| Bland_Chromatin | 1-10 | Cromatina suave |
| Normal_Nucleoli | 1-10 | Nucléolos normales |
| Mitoses | 1-10 | Mitosis |
| Class | 2 / 4 | OBJETIVO: Benigno/Maligno |

## Distribución: 65.5% benigno (2), 34.5% maligno (4)

## Notas

- Eliminar columna ID antes de modelar
- Alta correlación entre Uniformity_Cell_Size y Uniformity_Cell_Shape
- Clásico para SVM, regresión logística, KNN
