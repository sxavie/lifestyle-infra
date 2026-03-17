-- 6. Vista Calculada (Recetas + Macros)
-- Esta vista "aplana" la complejidad del cálculo de ingredientes para que el LLM pueda consultar directamente.
CREATE OR REPLACE VIEW recipes_with_macros AS
SELECT 
    r.id AS recipe_id,
    r.name AS recipe_name,
    r.description,
    r.tags,
    r.difficulty_level,
    -- Sumatoria de macros: (cantidad / 100) * valor_nutricional
    ROUND(SUM((ri.amount_grams / 100.0) * i.calories_per_100g), 0) AS total_calories,
    ROUND(SUM((ri.amount_grams / 100.0) * i.protein_per_100g), 1) AS total_protein,
    ROUND(SUM((ri.amount_grams / 100.0) * i.carbs_per_100g), 1) AS total_carbs,
    ROUND(SUM((ri.amount_grams / 100.0) * i.fat_per_100g), 1) AS total_fat,
    -- Agregamos una lista de alérgenos presentes en la receta
    (
        SELECT jsonb_agg(DISTINCT i2.allergen_type)
        FROM recipe_ingredients ri2
        JOIN ingredients i2 ON ri2.ingredient_id = i2.id
        WHERE ri2.recipe_id = r.id AND i2.is_allergen = true
    ) AS allergens_present
FROM recipes r
JOIN recipe_ingredients ri ON r.id = ri.recipe_id
JOIN ingredients i ON ri.ingredient_id = i.id
GROUP BY r.id, r.name, r.description, r.tags, r.difficulty_level;
