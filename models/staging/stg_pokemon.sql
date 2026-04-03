{{
  config(
    materialized='view'
  )
}}

-- Modelo de staging: limpieza básica de datos crudos de Airbyte
WITH source AS (
    SELECT * FROM {{ source('raw', 'pokemon_details') }}
),

renamed AS (
    SELECT
        id AS pokemon_id,
        name AS pokemon_name,
        height,
        weight,
        base_experience,
        -- En DuckDB/MotherDuck, asegúrate de que 'types' se maneje como JSON o LIST si es necesario
        types,
        _airbyte_extracted_at AS loaded_at
    FROM source
)

SELECT 
    * FROM renamed
