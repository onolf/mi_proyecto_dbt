# 🚀 Data Pipeline: PokeAPI & NewsAPI to MotherDuck

Este proyecto implementa un pipeline de datos moderno para la ingesta, transformación y modelado de datos provenientes de APIs externas (PokeAPI y NewsAPI) utilizando **Airbyte**, **dbt** y **MotherDuck**.

---

## 🏗️ Arquitectura

El pipeline sigue un enfoque de **ELT (Extract, Load, Transform)**:

| Fase | Herramienta | Detalle |
|------|-------------|---------|
| **Extract (E)** | Airbyte | Connector Builder con Substreams para PokeAPI |
| **Load (L)** | MotherDuck | DuckDB en la nube |
| **Transform (T)** | dbt | Modelado SQL con Jinja |

---

## 🛠️ Tecnologías Utilizadas

| Herramienta | Rol | Enlace |
|-------------|-----|--------|
| Airbyte | Orquestación / Ingesta | [airbyte.com](https://airbyte.com/) |
| MotherDuck | Data Warehouse | [motherduck.com](https://motherduck.com/) |
| dbt | Transformación | [getdbt.com](https://www.getdbt.com/) |
| SQL + Jinja | Lenguaje | — |

---

## 📋 Requisitos Previos

- Python **3.13+**
- `dbt-duckdb` instalado
- Token de autenticación de MotherDuck (`MOTHERDUCK_TOKEN`)

---

## ⚙️ Configuración del Entorno

### 1. Clonar el repositorio

```bash
git clone <tu-repo-url>
cd mi_proyecto_dbt
```

### 2. Configurar variables de entorno

```bash
export MOTHERDUCK_TOKEN="tu_token_aqui"
```

### 3. Verificar la conexión

```bash
dbt debug
```

---

## 🚀 Ejecución del Pipeline

Para procesar los datos y aplicar las transformaciones de staging y marts:

```bash
# Ejecutar todas las transformaciones
dbt run

# Generar y visualizar la documentación del linaje de datos
dbt docs generate
dbt docs serve
```

---

## 📂 Estructura del Proyecto

```
mi_proyecto_dbt
├── analyses
├── dbt_project.yml
├── logs
│   └── dbt.log
├── macros
├── models
│   ├── intermediate
│   │   ├── dev.duckdb
│   │   └── int_pokemon_with_types.sql
│   ├── marts
│   │   └── obt_pokemon.sql
│   └── staging
│       ├── _sources.yml
│       ├── dev.duckdb
│       ├── stg_news_everything.sql
│       └── stg_pokemon.sql
├── profiles.yml
└── README.md
```

> Los modelos en `marts/` están optimizados para consumo directo desde herramientas de BI como **Power BI** o **Looker**.

---

## 🎓 Contexto Académico

Desarrollado para la **Maestría en Inteligencia Artificial y Análisis de Datos**  
📍 FPUNA — 2025/2026

