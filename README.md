# 📊 Sales Performance Analysis | SQL & Power BI

Proyecto **end-to-end de Data Analytics** enfocado en analizar el rendimiento comercial de una empresa a partir de datos de ventas.

El proyecto abarca el proceso completo de análisis: exploración y validación de datos con **MySQL y SQL**, limpieza y transformación, construcción del **Data Model**, creación de métricas con **DAX** y desarrollo de un dashboard interactivo en **Power BI**.

El objetivo final es transformar datos comerciales en información útil para la toma de decisiones.

---

## 🎯 Objetivo del proyecto

Analizar el rendimiento del proceso comercial para identificar patrones, oportunidades de mejora y los principales factores asociados a la generación de ingresos.

El análisis busca responder preguntas como:

- ¿Cuál es el rendimiento general del equipo comercial?
- ¿Qué vendedores presentan las mayores tasas de cierre?
- ¿Qué productos tienen mejor rendimiento?
- ¿Dónde se concentran las oportunidades perdidas?
- ¿Qué sectores generan mayor facturación?
- ¿Cómo evolucionan las ventas a lo largo del tiempo?
- ¿Cómo varía el rendimiento entre regiones?
- ¿Cuál es el ticket promedio de las ventas?

---

## 🛠️ Tech Stack

- **MySQL**
- **SQL**
- **Power BI**
- **Power Query**
- **DAX**
- **Data Modeling**
- **Data Cleaning**
- **Data Visualization**
- **Business Intelligence**

---

## 🔄 Workflow del proyecto

### 1. Data Exploration con SQL

Los datos fueron cargados y explorados en **MySQL** para comprender la estructura del dataset y validar su calidad antes de comenzar el análisis.

Mediante consultas SQL se realizaron tareas como:

- Conteo y validación de registros.
- Verificación de `opportunity_id`.
- Análisis de las diferentes etapas del `sales pipeline`.
- Identificación de valores faltantes.
- Validación de relaciones entre tablas.
- Análisis mediante `JOIN`, `GROUP BY`, `CASE`, agregaciones y filtros.
- Resolución de diferentes preguntas de negocio.

---

### 2. Data Cleaning

Durante el proceso de validación se detectó una inconsistencia en el nombre de uno de los productos:

`GTXPro` → `GTX Pro`

El problema impedía una correspondencia correcta entre la información del **sales pipeline** y la tabla de productos.

Primero se identificaron los registros afectados y posteriormente se corrigió el valor mediante SQL.

Después de realizar la corrección se ejecutaron nuevamente las consultas de validación para comprobar la consistencia de los datos.

---

### 3. Data Transformation con Power Query

Los datos fueron cargados en **Power BI** y revisados mediante **Power Query** antes de construir el modelo.

Durante esta etapa se verificaron:

- Tipos de datos.
- Campos de fecha.
- Variables numéricas.
- Estructura de las tablas.
- Calidad general de los datos.

El objetivo fue garantizar que la información estuviera correctamente preparada para el análisis.

---

### 4. Data Modeling

Se construyó un **Data Model relacional** conectando la información comercial proveniente de distintas tablas.

El modelo utiliza información de:

- `sales_pipeline`
- `sales_teams`
- `accounts`
- `products`

Las relaciones permiten analizar las ventas desde distintas dimensiones como vendedores, productos, regiones, clientes y sectores.

---

### 5. DAX & KPIs

Se desarrollaron diferentes **measures en DAX** para calcular los principales KPIs comerciales.

Entre ellos:

- Total de oportunidades.
- Negocios ganados.
- Oportunidades perdidas.
- Ventas ganadas.
- Tasa de cierre.
- Ticket promedio.
- Duración promedio del ciclo de venta.

Estas measures permiten que los indicadores respondan dinámicamente a los filtros aplicados en el dashboard.

---

## 📊 Power BI Dashboard

El dashboard final está compuesto por **dos páginas interactivas**.

### Executive Overview

La primera página proporciona una visión ejecutiva del rendimiento comercial.

Incluye KPIs y visualizaciones relacionadas con:

- Facturación total.
- Oportunidades totales.
- Negocios ganados.
- Ticket promedio.
- Tasa de cierre.
- Facturación por producto.
- Facturación por región.
- Resultados de oportunidades.
- Top vendedores.
- Top clientes.
- Evolución mensual de ventas.

![Executive Overview](images/executive_overview.png)

---

### Sales Analysis

La segunda página permite profundizar en el rendimiento comercial y analizar diferentes dimensiones del negocio.

Incluye:

- Top vendedores por tasa de cierre.
- Relación entre tasa de cierre y ventas ganadas.
- Tasa de cierre por producto.
- Oportunidades perdidas por producto.
- Duración promedio del ciclo de venta.
- Facturación por sector.

Además, se incorporaron **interactive slicers** para analizar los resultados por:

- Región.
- Producto.
- Mes.

![Sales Analysis](images/sales_analysis.png)

---

## 💡 Business Insights

A partir del análisis se identificaron tres resultados principales:

### 1. Eficiencia comercial

**Hayden Neloms** presenta la mayor tasa de cierre del equipo, alcanzando un **70,4 %**.

Esto lo posiciona como el vendedor con mayor efectividad para convertir oportunidades cerradas en negocios ganados.

---

### 2. Performance por producto

**MG Special** registra la mayor tasa de cierre entre los productos, con un **64,8 %**.

Sin embargo, también acumula **430 oportunidades perdidas**, mostrando que una alta tasa de conversión puede coexistir con un volumen considerable de oportunidades no concretadas.

---

### 3. Revenue por sector

El sector **Retail** lidera la generación de ingresos con **$1.867.528 en ventas ganadas**.

Esto lo convierte en el sector con mayor aporte a la facturación dentro del período analizado.

---

## 📁 Estructura del repositorio

```text
sales-performance-analysis/
│
├── README.md
│
├── sql/
│   └── sales_analysis.sql
│
└── images/
    ├── executive_overview.png
    └── sales_analysis.png
```

---

## 💻 SQL Analysis

El archivo:

`sql/sales_analysis.sql`

contiene las consultas utilizadas durante las etapas de **Data Exploration, Data Validation, Data Cleaning y Business Analysis**.

Entre las técnicas utilizadas se encuentran:

`SELECT` · `WHERE` · `JOIN` · `GROUP BY` · `ORDER BY` · `CASE` · `COUNT` · `SUM` · `AVG` · `DISTINCT` · `UPDATE`

---

## 📌 Conclusión

Este proyecto demuestra un workflow completo de **Data Analytics**, comenzando con datos almacenados en MySQL y finalizando con un dashboard interactivo orientado a la toma de decisiones.

El proceso integra **SQL, Data Cleaning, Data Transformation, Data Modeling, DAX, KPIs, Data Visualization y Business Intelligence**, permitiendo transformar datos comerciales en información accionable.

---

## 👤 Autor

**Lucas Píriz**

Data Analyst | Power BI | SQL | MySQL | Excel | DAX | Power Query
