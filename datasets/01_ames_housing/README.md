# Ames Housing Dataset

## Información general

| Campo | Detalle |
|-------|---------|
| **Fuente** | Kaggle — [prevek18/ames-housing](https://www.kaggle.com/datasets/prevek18/ames-housing) |
| **Origen original** | Dean De Cock (2011), Iowa State University |
| **Filas** | 2,930 |
| **Columnas** | 82 |
| **Tarea ML** | Regresión |
| **Variable objetivo** | `SalePrice` (precio de venta en USD) |
| **Valores faltantes** | Sí (columnas de sótano, garaje, piscina, chimenea) |

## Descripción

Precios de venta de viviendas en Ames, Iowa (2006–2010). Alternativa moderna y más compleja al clásico Boston Housing. Incluye características físicas, de calidad y de ubicación de cada propiedad.

## Variables principales

| Variable | Tipo | Descripción |
|----------|------|-------------|
| `SalePrice` | Numérica | Precio de venta en USD — **objetivo** |
| `GrLivArea` | Numérica | Área habitable sobre el suelo (ft²) |
| `OverallQual` | Ordinal 1–10 | Calidad general del material y acabado |
| `YearBuilt` | Numérica | Año de construcción original |
| `TotalBsmtSF` | Numérica | Área total del sótano (ft²) |
| `GarageCars` | Numérica | Capacidad del garaje (nº de autos) |
| `Neighborhood` | Categórica | Barrio dentro de Ames (25 valores) |
| `LotArea` | Numérica | Tamaño del terreno (ft²) |
| `BldgType` | Categórica | Tipo de vivienda |
| `MSZoning` | Categórica | Clasificación de zonificación |

## Distribución de tipos de variables

- 23 numéricas continuas
- 23 numéricas discretas
- 23 nominales (categóricas sin orden)
- 23 ordinales

## Columnas con más valores faltantes

| Columna | % Faltante | Descripción |
|---------|-----------|-------------|
| `PoolQC` | ~99.5% | Calidad de piscina (pocas casas tienen) |
| `MiscFeature` | ~96.3% | Características misceláneas |
| `Alley` | ~93.2% | Tipo de acceso por callejón |
| `Fence` | ~80.8% | Calidad del cercado |
| `FireplaceQu` | ~47.3% | Calidad de chimenea |

> Nota: los NA en estas columnas suelen significar "no existe" (sin piscina, sin chimenea, etc.), no que el dato sea desconocido.

## Notas para el examen

- Requiere **feature engineering** extenso
- Muchas variables categóricas con alta cardinalidad
- Ideal para comparar: regresión lineal, Ridge, Lasso, Random Forest, XGBoost
- `SalePrice` presenta distribución sesgada a la derecha → considerar transformación log
