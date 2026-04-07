# Meningitis Dataset with Missing Values

## Información general

| Campo | Detalle |
|-------|---------|
| **Fuente** | Kaggle — meningitis-dataset-with-missing-values |
| **Filas** | ~400 |
| **Columnas** | ~20 |
| **Tarea ML** | Clasificación / Imputación de datos |
| **Variable objetivo** | Tipo de meningitis |
| **Valores faltantes** | Sí — alto porcentaje (por diseño del dataset) |

## Descripción

Datos clínicos de pacientes con meningitis. Diseñado para practicar técnicas de imputación de valores faltantes. El patrón de NAs es Missing Not At Random (MNAR).

## Variables típicas

| Categoría | Variables |
|-----------|-----------|
| Demografía | Edad, sexo |
| Síntomas | Fiebre, cefalea, rigidez de nuca, fotofobia, vómito |
| LCR | Glucosa, proteínas, células, presión |
| Laboratorio | Leucocitos, neutrófilos, glucosa sérica |

## Métodos de imputación a comparar

1. Imputación simple: media, mediana, moda
2. KNN Imputer (k vecinos más cercanos)
3. Regresión (IterativeImputer / MICE)
4. Eliminación: listwise vs pairwise deletion

## Notas para el examen

- Analizar patrón de NAs con missingno (Python) o VIM (R)
- Variables con >50% faltantes: considerar eliminar
- Comparar performance del modelo con distintas estrategias de imputación
