SELECT
    pokemon_id
FROM {{ ref('obt_pokemon') }}
WHERE power_tier = 'Legendary' AND base_experience < 200
