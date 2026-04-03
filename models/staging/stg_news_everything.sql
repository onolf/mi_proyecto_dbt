{{
  config(
    materialized='view'
  )
}}

-- Modelo de staging: Limpieza de noticias (Source: everything)
WITH source AS (
    SELECT * FROM {{ source('raw', 'everything') }}
),

renamed AS (
    SELECT
        -- Es buena práctica prefijar con el nombre de la entidad (news/article)
        title AS article_title,
        author AS article_author,
        url AS article_url,
        -- Convertimos a timestamp si viene como string de la API
        CAST(publishedat AS TIMESTAMP) AS published_at,
        _airbyte_extracted_at AS loaded_at
    FROM source
)

-- Filtramos registros que no tengan título (ruido común en APIs de noticias)
SELECT 
    * FROM renamed
WHERE article_title IS NOT NULL
