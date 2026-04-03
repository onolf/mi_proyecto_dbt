{{
  config(
    materialized='ephemeral' 
  )
}}

-- O 'table' si prefieres que persista en MotherDuck
-- Capa intermedia: Aplanado de la estructura JSON de la PokeAPI
WITH pokemon AS (
    SELECT * FROM {{ ref('stg_pokemon') }}
),

extracted_types AS (
    SELECT
        pokemon_id,
        pokemon_name,
        height,
        weight,
        base_experience,
        -- Extracción usando operadores de DuckDB para JSON
        -- ->  obtiene el objeto
        -- ->> obtiene el valor como texto (string)
        types->0->'type'->>'name' AS type_primary,
        types->1->'type'->>'name' AS type_secondary,
        loaded_at
    FROM pokemon
)

SELECT 
    * FROM extracted_types
