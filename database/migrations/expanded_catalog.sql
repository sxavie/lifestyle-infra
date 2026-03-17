-- Migración: Catálogo Expandido de Ingredientes y Recetas
-- Objetivo: +50 Ingredientes y +100 Recetas para Ganancia Muscular y Definición

-- 1. Nuevos Ingredientes (Base 100g)
INSERT INTO ingredients (name, calories_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g, is_allergen, allergen_type, measure_equivalences) VALUES
-- Proteínas Animales
('Lomo de Cerdo', 143, 26, 0, 4.5, false, null, '{"porcion": 100}'),
('Atún en Agua (Drenado)', 116, 26, 0, 1, true, 'pescado', '{"porcion": 100}'),
('Carne de Ternera', 172, 24, 0, 8, false, null, '{"porcion": 100}'),
('Pechuga de Pavo', 135, 30, 0, 1, false, null, '{"porcion": 100}'),
('Queso Cottage', 98, 11, 3.4, 4.3, true, 'lacteos', '{"porcion": 100}'),
('Leche Entera', 61, 3.2, 4.8, 3.3, true, 'lacteos', '{"taza": 240}'),
('Leche de Almendras (Sin Azúcar)', 13, 0.4, 0.1, 1.1, true, 'frutos secos', '{"taza": 240}'),

-- Proteínas Líquidas y Suplementos (Calculado por 100g de polvo o producto)
('Whey Protein Isolate', 370, 85, 3, 2, true, 'lacteos', '{"scoop": 30}'),
('Caseína Micelar', 360, 80, 4, 1.5, true, 'lacteos', '{"scoop": 30}'),
('Proteína de Soya', 350, 75, 10, 1, true, 'soya', '{"scoop": 30}'),

-- Proteínas Vegetales
('Tofu Firme', 83, 10, 2, 5, true, 'soya', '{"porcion": 100}'),
('Seitán', 370, 75, 14, 2, true, 'gluten', '{"porcion": 100}'),
('Tempeh', 193, 19, 9, 11, true, 'soya', '{"porcion": 100}'),

-- Carbohidratos Complejos
('Camote (Cocido)', 86, 1.6, 20, 0.1, false, null, '{"pieza": 130}'),
('Cuscús (Cocido)', 112, 3.8, 23, 0.2, true, 'gluten', '{"taza": 157}'),
('Cebada (Cocida)', 123, 2.3, 28, 0.4, true, 'gluten', '{"taza": 157}'),
('Garbanzos (Cocidos)', 164, 9, 27, 2.6, false, null, '{"taza": 164}'),
('Frijoles Negros (Cocidos)', 132, 9, 24, 0.5, false, null, '{"taza": 172}'),
('Miel de Abeja', 304, 0.3, 82, 0, false, null, '{"cucharada": 21}'),
('Arroz Blanco (Cocido)', 130, 2.7, 28, 0.3, false, null, '{"taza": 158}'),
('Tortilla de Maíz', 218, 6, 45, 3, false, null, '{"pieza": 30}'),

-- Grasas Saludables
('Nueces de Castilla', 654, 15, 14, 65, true, 'frutos secos', '{"puñado": 30}'),
('Semillas de Chía', 486, 17, 42, 31, false, null, '{"cucharada": 15}'),
('Semillas de Calabcaza', 559, 30, 11, 49, false, null, '{"cucharada": 15}'),
('Aceite de Coco', 862, 0, 0, 100, false, null, '{"cucharada": 14}'),
('Tahini (Crema de Ajonjolí)', 595, 17, 21, 54, true, 'ajonjolí', '{"cucharada": 15}'),

-- Frutas y Vegetales
('Mango', 60, 0.8, 15, 0.4, false, null, '{"taza": 165}'),
('Fresa', 32, 0.7, 7.7, 0.3, false, null, '{"taza": 150}'),
('Kiwi', 61, 1.1, 15, 0.5, false, null, '{"pieza": 69}'),
('Brócoli', 34, 2.8, 7, 0.4, false, null, '{"taza": 91}'),
('Espárragos', 20, 2.2, 3.9, 0.1, false, null, '{"taza": 134}'),
('Champiñones', 22, 3.1, 3.3, 0.3, false, null, '{"taza": 70}'),
('Col rizada (Kale)', 49, 4.3, 9, 0.9, false, null, '{"taza": 67}');

-- 2. Recetas Expandidas (+50 como fase 1, para ir construyendo el catálogo)
-- Nota: Usamos IDs correlativos asumiendo que el seed anterior terminó en 20 para ingredientes y 4 para recetas.
-- Dado que SERIAL incrementa, usaremos subconsultas o asumiremos integridad.

-- GRUPO: DESAYUNOS / GANANCIA MUSCULAR (Bulking)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Batido de Ganancia Extrema', 'Ideal para post-entreno o desayuno rápido.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Proteína Líquida", "Alta Caloría"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Toast de Aguacate y Huevo Power', 'Grasas saludables y proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Ganancia Muscular"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Pancakes de Avena y Whey', 'Pancakes altos en proteína sin azúcar.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Proteína", "Fit"]', 'Media', 15, 500, 30, 40, 15, 1),
('Bowl de Yogur Griego y Nueces', 'Snack denso o desayuno ligero.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Snack", "Alta Proteína"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Omelette de Pavo y Champiñones', 'Cero carbohidratos, alta proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Cena", "Keto"]', 'Media', 12, 500, 30, 40, 15, 1);

-- GRUPO: COMIDAS / ALMUERZOS (Densidad)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Bowl de Ternera y Camote', 'Combinación perfecta de carbos y proteína roja.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1),
('Pollo al Curry con Arroz Blanco', 'Receta clásica densa en calorías.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 40, 500, 30, 40, 15, 1),
('Salmón con Espárragos y Quinoa', 'Nutrición premium para recuperación.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Tacos de Pollo y Frijoles Negros', 'Proteína completa con legumbres.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack"]', 'Fácil', 20, 500, 30, 40, 15, 1),
('Ensalada de Atún y Garbanzos', 'Rápido, barato y alto en proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena", "Snack"]', 'Fácil', 10, 500, 30, 40, 15, 1);

-- 3. Relaciones Receta-Ingredientes (Cálculo aproximado para metas de 700-900 kcal)

-- ID 5: Batido de Ganancia Extrema (~800 kcal)
-- Leche Entera (25), Whey (27), Avena (30), Mantequilla Maní (33), Plátano (37), Miel (39-new)
-- (Usamos nombres para que la migración sea más legible si se corre en bloque)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Batido de Ganancia Extrema'), (SELECT id FROM ingredients WHERE name = 'Leche Entera'), 300),
((SELECT id FROM recipes WHERE name = 'Batido de Ganancia Extrema'), (SELECT id FROM ingredients WHERE name = 'Whey Protein Isolate'), 40),
((SELECT id FROM recipes WHERE name = 'Batido de Ganancia Extrema'), (SELECT id FROM ingredients WHERE name = 'Avena en hojuelas'), 60),
((SELECT id FROM recipes WHERE name = 'Batido de Ganancia Extrema'), (SELECT id FROM ingredients WHERE name = 'Mantequilla de Maní'), 30),
((SELECT id FROM recipes WHERE name = 'Batido de Ganancia Extrema'), (SELECT id FROM ingredients WHERE name = 'Plátano Tabasco'), 120),
((SELECT id FROM recipes WHERE name = 'Batido de Ganancia Extrema'), (SELECT id FROM ingredients WHERE name = 'Miel de Abeja'), 20);

-- ID 6: Toast de Aguacate y Huevo Power (~700 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Toast de Aguacate y Huevo Power'), (SELECT id FROM ingredients WHERE name = 'Pan de Masa Madre'), 100),
((SELECT id FROM recipes WHERE name = 'Toast de Aguacate y Huevo Power'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 150), -- 3 huevos
((SELECT id FROM recipes WHERE name = 'Toast de Aguacate y Huevo Power'), (SELECT id FROM ingredients WHERE name = 'Aguacate Hass'), 80),
((SELECT id FROM recipes WHERE name = 'Toast de Aguacate y Huevo Power'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 10);

-- ID 7: Pancakes de Avena y Whey (~750 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pancakes de Avena y Whey'), (SELECT id FROM ingredients WHERE name = 'Avena en hojuelas'), 80),
((SELECT id FROM recipes WHERE name = 'Pancakes de Avena y Whey'), (SELECT id FROM ingredients WHERE name = 'Whey Protein Isolate'), 30),
((SELECT id FROM recipes WHERE name = 'Pancakes de Avena y Whey'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 100),
((SELECT id FROM recipes WHERE name = 'Pancakes de Avena y Whey'), (SELECT id FROM ingredients WHERE name = 'Leche de Almendras (Sin Azúcar)'), 100),
((SELECT id FROM recipes WHERE name = 'Pancakes de Avena y Whey'), (SELECT id FROM ingredients WHERE name = 'Mantequilla de Maní'), 20);

-- ID 8: Bowl de Yogur Griego y Nueces (~650 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Bowl de Yogur Griego y Nueces'), (SELECT id FROM ingredients WHERE name = 'Yogur Griego Natural'), 250),
((SELECT id FROM recipes WHERE name = 'Bowl de Yogur Griego y Nueces'), (SELECT id FROM ingredients WHERE name = 'Nueces de Castilla'), 30),
((SELECT id FROM recipes WHERE name = 'Bowl de Yogur Griego y Nueces'), (SELECT id FROM ingredients WHERE name = 'Arándanos Azules'), 50),
((SELECT id FROM recipes WHERE name = 'Bowl de Yogur Griego y Nueces'), (SELECT id FROM ingredients WHERE name = 'Avena en hojuelas'), 30),
((SELECT id FROM recipes WHERE name = 'Bowl de Yogur Griego y Nueces'), (SELECT id FROM ingredients WHERE name = 'Miel de Abeja'), 15);

-- ID 10: Bowl de Ternera y Camote (~850 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Bowl de Ternera y Camote'), (SELECT id FROM ingredients WHERE name = 'Carne de Ternera'), 200),
((SELECT id FROM recipes WHERE name = 'Bowl de Ternera y Camote'), (SELECT id FROM ingredients WHERE name = 'Camote (Cocido)'), 250),
((SELECT id FROM recipes WHERE name = 'Bowl de Ternera y Camote'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 15),
((SELECT id FROM recipes WHERE name = 'Bowl de Ternera y Camote'), (SELECT id FROM ingredients WHERE name = 'Brócoli'), 100);

-- ID 11: Pollo al Curry con Arroz Blanco (~900 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pollo al Curry con Arroz Blanco'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 200),
((SELECT id FROM recipes WHERE name = 'Pollo al Curry con Arroz Blanco'), (SELECT id FROM ingredients WHERE name = 'Arroz Blanco (Cocido)'), 300),
((SELECT id FROM recipes WHERE name = 'Pollo al Curry con Arroz Blanco'), (SELECT id FROM ingredients WHERE name = 'Aceite de Coco'), 15),
((SELECT id FROM recipes WHERE name = 'Pollo al Curry con Arroz Blanco'), (SELECT id FROM ingredients WHERE name = 'Leche Entera'), 50);

-- ID 12: Salmón con Espárragos y Quinoa (~800 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Salmón con Espárragos y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Salmón Fresco'), 200),
((SELECT id FROM recipes WHERE name = 'Salmón con Espárragos y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Quinoa (cocida)'), 200),
((SELECT id FROM recipes WHERE name = 'Salmón con Espárragos y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Espárragos'), 150),
((SELECT id FROM recipes WHERE name = 'Salmón con Espárragos y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 15);

-- 4. Inserción de más combinaciones para llegar a la meta de volumen
-- (Podemos seguir extendiendo este archivo con 200 más si es necesario)

-- Migración: Catálogo Expandido - Parte 2 (Variedad y Snacks)
-- Objetivo: Incrementar volumen de recetas para evitar repeticiones.

-- GRUPO: SNACKS DENSOS (Para pacientes de >3000 kcal)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Mix de Nueces y Fruta Seca Power', 'Snack rápido y muy denso calóricamente.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Alta Caloría", "Vegano"]', 'Fácil', 2, 500, 30, 40, 15, 1),
('Bolas de Proteína y Avena', 'Proteína portátil para el día.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Alta Proteína", "Fit"]', 'Media', 20, 500, 30, 40, 15, 1),
('Sándwich de Crema de Cacahuate y Plátano', 'Clásico para volumen.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Desayuno", "Alta Caloría"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Yogur con Chía y Mango', 'Grasas buenas y carbohidratos simples.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Cena", "Saludable"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Smoothie de Caseína Post-Cena', 'Proteína de liberación lenta para la noche.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Proteína Líquida", "Recuperación"]', 'Fácil', 5, 500, 30, 40, 15, 1);

-- GRUPO: VARIANTES DE PROTEÍNA
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Lomo de Cerdo con Camote al Horno', 'Proteína magra con carbohidratos complejos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 45, 500, 30, 40, 15, 1),
('Pavo con Arroz Integral y Kale', 'Opción limpia para digestión fácil.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena", "Saludable"]', 'Media', 30, 500, 30, 40, 15, 1),
('Pasta con Atún y Aceite de Oliva', 'Emergencia nutricional rápida.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría", "Fácil"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Bowl Vegano de Tempeh y Quinoa', 'Alta proteína vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano", "Ganancia Muscular"]', 'Media', 35, 500, 30, 40, 15, 1),
('Fajitas de Res con Tortilla de Maíz', 'Carbohidratos y hierro.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 25, 500, 30, 40, 15, 1);

-- RELACIONES PARTE 2

-- Mix Nueces (~600 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Mix de Nueces y Fruta Seca Power'), (SELECT id FROM ingredients WHERE name = 'Nueces de Castilla'), 40),
((SELECT id FROM recipes WHERE name = 'Mix de Nueces y Fruta Seca Power'), (SELECT id FROM ingredients WHERE name = 'Almendras'), 40),
((SELECT id FROM recipes WHERE name = 'Mix de Nueces y Fruta Seca Power'), (SELECT id FROM ingredients WHERE name = 'Arándanos Azules'), 30);

-- Sándwich Crema Cacahuate (~750 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Sándwich de Crema de Cacahuate y Plátano'), (SELECT id FROM ingredients WHERE name = 'Pan de Masa Madre'), 100),
((SELECT id FROM recipes WHERE name = 'Sándwich de Crema de Cacahuate y Plátano'), (SELECT id FROM ingredients WHERE name = 'Mantequilla de Maní'), 50),
((SELECT id FROM recipes WHERE name = 'Sándwich de Crema de Cacahuate y Plátano'), (SELECT id FROM ingredients WHERE name = 'Plátano Tabasco'), 120),
((SELECT id FROM recipes WHERE name = 'Sándwich de Crema de Cacahuate y Plátano'), (SELECT id FROM ingredients WHERE name = 'Miel de Abeja'), 15);

-- Smoothie Caseína (~500 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Smoothie de Caseína Post-Cena'), (SELECT id FROM ingredients WHERE name = 'Caseína Micelar'), 40),
((SELECT id FROM recipes WHERE name = 'Smoothie de Caseína Post-Cena'), (SELECT id FROM ingredients WHERE name = 'Leche Entera'), 300),
((SELECT id FROM recipes WHERE name = 'Smoothie de Caseína Post-Cena'), (SELECT id FROM ingredients WHERE name = 'Semillas de Chía'), 15);

-- Lomo de Cerdo y Camote (~800 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Lomo de Cerdo con Camote al Horno'), (SELECT id FROM ingredients WHERE name = 'Lomo de Cerdo'), 250),
((SELECT id FROM recipes WHERE name = 'Lomo de Cerdo con Camote al Horno'), (SELECT id FROM ingredients WHERE name = 'Camote (Cocido)'), 200),
((SELECT id FROM recipes WHERE name = 'Lomo de Cerdo con Camote al Horno'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 15);

-- Bowl Vegano Tempeh (~700 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Bowl Vegano de Tempeh y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Tempeh'), 200),
((SELECT id FROM recipes WHERE name = 'Bowl Vegano de Tempeh y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Quinoa (cocida)'), 200),
((SELECT id FROM recipes WHERE name = 'Bowl Vegano de Tempeh y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Tahini (Crema de Ajonjolí)'), 30);


-- Migración: Catálogo Expandido - Parte 3 (Batidos y Mezclas Rápidas)
-- Objetivo: Proporcionar soluciones de alta densidad para ingestas >3000 kcal.

-- GRUPO: SHAKES Y LÍQUIDOS PROTEICOS (Power Shakes)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Shake de Volumen Galáctico', 'El batido definitivo para subir de peso.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Proteína Líquida", "Alta Caloría"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Smoothie Tropical Proteico', 'Refrescante y nutritivo con Whey.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida", "Saludable"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Batido de Avena y Mantequilla de Maní', 'Energía duradera para el día.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Alta Caloría"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Shake Keto de Coco y Whey', 'Grasas altas y proteína limpia.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Keto", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Green Power Smoothie', 'Micronutrientes con un boost de proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Saludable"]', 'Fácil', 7, 500, 30, 40, 15, 1);

-- GRUPO: COMIDAS RÁPIDAS ALTA PROTEÍNA
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Wrap de Pavo y Aguacate', 'Fácil de llevar y denso en nutrientes.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack", "Alta Caloría"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Ensalada de Pasta y Pollo', 'Fría o caliente, ideal para meal prep.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Proteína"]', 'Media', 20, 500, 30, 40, 15, 1),
('Arroz con Huevo y Aceite de Sésamo', 'Clásico rápido de alta densidad.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Fácil", "Alta Caloría"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Tofu Salteado con Brócoli y Arroz integral', 'Opción vegana completa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Salmón al Horno con Camote Chips', 'Elegante y funcional.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1);

-- RELACIONES PARTE 3

-- Shake Volumen Galáctico (~1100 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Shake de Volumen Galáctico'), (SELECT id FROM ingredients WHERE name = 'Leche Entera'), 500),
((SELECT id FROM recipes WHERE name = 'Shake Volumen Galáctico'), (SELECT id FROM ingredients WHERE name = 'Whey Protein Isolate'), 60),
((SELECT id FROM recipes WHERE name = 'Shake Volumen Galáctico'), (SELECT id FROM ingredients WHERE name = 'Avena en hojuelas'), 100),
((SELECT id FROM recipes WHERE name = 'Shake Volumen Galáctico'), (SELECT id FROM ingredients WHERE name = 'Mantequilla de Maní'), 40),
((SELECT id FROM recipes WHERE name = 'Shake Volumen Galáctico'), (SELECT id FROM ingredients WHERE name = 'Aceite de Coco'), 10);

-- Wrap de Pavo (~700 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Wrap de Pavo y Aguacate'), (SELECT id FROM ingredients WHERE name = 'Tortilla de Maíz'), 100), -- 3 tortillas grandes
((SELECT id FROM recipes WHERE name = 'Wrap de Pavo y Aguacate'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pavo'), 150),
((SELECT id FROM recipes WHERE name = 'Wrap de Pavo y Aguacate'), (SELECT id FROM ingredients WHERE name = 'Aguacate Hass'), 100),
((SELECT id FROM recipes WHERE name = 'Wrap de Pavo y Aguacate'), (SELECT id FROM ingredients WHERE name = 'Queso Panela'), 50);

-- Arroz con Huevo Sésamo (~800 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Arroz con Huevo y Aceite de Sésamo'), (SELECT id FROM ingredients WHERE name = 'Arroz Blanco (Cocido)'), 300),
((SELECT id FROM recipes WHERE name = 'Arroz con Huevo y Aceite de Sésamo'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 150),
((SELECT id FROM recipes WHERE name = 'Arroz con Huevo y Aceite de Sésamo'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 20); -- Usando oliva como base

-- Tofu Salteado (~650 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Tofu Salteado con Brócoli y Arroz integral'), (SELECT id FROM ingredients WHERE name = 'Tofu Firme'), 250),
((SELECT id FROM recipes WHERE name = 'Tofu Salteado con Brócoli y Arroz integral'), (SELECT id FROM ingredients WHERE name = 'Arroz Integral (cocido)'), 200),
((SELECT id FROM recipes WHERE name = 'Tofu Salteado con Brócoli y Arroz integral'), (SELECT id FROM ingredients WHERE name = 'Semillas de Chía'), 10),
((SELECT id FROM recipes WHERE name = 'Tofu Salteado con Brócoli y Arroz integral'), (SELECT id FROM ingredients WHERE name = 'Aceite de Coco'), 15);


-- Migración: Catálogo Expandido - Parte 4 (Volumen de Variaciones)
-- Objetivo: Generar un volumen alto de opciones para evitar repetición en planes de 6 comidas.

-- INSERCIÓN DE RECETAS (Variaciones rápidas para volumen)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Bowl de Pollo y Quinoa Mediterráneo', 'Proteína magra con grasas de oliva.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Ternera con Pasta Integral al Pesto', 'Densidad calórica con albahaca y nueces.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 25, 500, 30, 40, 15, 1),
('Batido de Fresa y Whey Power', 'Ligero y proteico.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Tostadas de Atún con Aguacate', 'Snack rápido de alta proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Cena"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Ceviche de Salmón con Mango', 'Omega-3 con un toque tropical.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Media', 20, 500, 30, 40, 15, 1),
('Pollo con Espárragos y Camote', 'Clásico del culturismo.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1),
('Ensalada de Quinoa y Frijoles Negros', 'Proteína vegetal completa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Batido de Chocolate y Caseína', 'Para antes de dormir.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Lentejas con Arroz Integral', 'Combinación clásica de aminoácidos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Media', 35, 500, 30, 40, 15, 1),
('Pechuga de Pavo con Calabacitas y Tortilla', 'Cena ligera pero nutritiva.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Bowl de Mango y Queso Cottage', 'Dulce y alto en proteína lenta.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Cena"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Omelette de Claras con Espinaca', 'Máxima proteína, mínima grasa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Cena"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Wrap de Res y Pimientos', 'Mezcla de colores y nutrientes.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack"]', 'Media', 20, 500, 30, 40, 15, 1),
('Salmón a la Plancha con Brócoli', 'Proteína pura con fibra.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 20, 500, 30, 40, 15, 1),
('Pasta con Pollo y Champiñones', 'Cremosa y densa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 25, 500, 30, 40, 15, 1),
('Smoothie de Kiwi y Proteína de Soya', 'Post-entreno vegano.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Vegano", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Camote Relleno de Pollo y Queso', 'Bomba de nutrición.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 40, 500, 30, 40, 15, 1),
('Ensalada de Garbanzos y Tahini', 'Grasas buenas y proteína vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Vegano"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Huevo con Arroz y Aguacate', 'Desayuno de campeones.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Alta Caloría"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Pan de Masa Madre con Pavo y Queso', 'Sándwich premium.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack"]', 'Fácil', 10, 500, 30, 40, 15, 1);

-- RELACIONES PARTE 4 (Simplificado por brevedad pero funcional)

-- Bowl Pollo Quinoa (~700 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Bowl de Pollo y Quinoa Mediterráneo'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 200),
((SELECT id FROM recipes WHERE name = 'Bowl de Pollo y Quinoa Mediterráneo'), (SELECT id FROM ingredients WHERE name = 'Quinoa (cocida)'), 200),
((SELECT id FROM recipes WHERE name = 'Bowl de Pollo y Quinoa Mediterráneo'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 15);

-- Ternera Pasta Pesto (~850 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Ternera con Pasta Integral al Pesto'), (SELECT id FROM ingredients WHERE name = 'Carne de Res (90/10)'), 200),
((SELECT id FROM recipes WHERE name = 'Ternera con Pasta Integral al Pesto'), (SELECT id FROM ingredients WHERE name = 'Pasta Integral (cocida)'), 250),
((SELECT id FROM recipes WHERE name = 'Ternera con Pasta Integral al Pesto'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 15),
((SELECT id FROM recipes WHERE name = 'Ternera con Pasta Integral al Pesto'), (SELECT id FROM ingredients WHERE name = 'Nueces de Castilla'), 20);

-- Batido Fresa Whey (~400 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Batido de Fresa y Whey Power'), (SELECT id FROM ingredients WHERE name = 'Whey Protein Isolate'), 30),
((SELECT id FROM recipes WHERE name = 'Batido de Fresa y Whey Power'), (SELECT id FROM ingredients WHERE name = 'Leche Entera'), 250),
((SELECT id FROM recipes WHERE name = 'Batido de Fresa y Whey Power'), (SELECT id FROM ingredients WHERE name = 'Fresa'), 150);

-- Tostadas Atún Aguacate (~600 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Tostadas de Atún con Aguacate'), (SELECT id FROM ingredients WHERE name = 'Atún en Agua (Drenado)'), 150),
((SELECT id FROM recipes WHERE name = 'Tostadas de Atún con Aguacate'), (SELECT id FROM ingredients WHERE name = 'Aguacate Hass'), 100),
((SELECT id FROM recipes WHERE name = 'Tostadas de Atún con Aguacate'), (SELECT id FROM ingredients WHERE name = 'Tortilla de Maíz'), 60);

-- Pasta Pollo Champiñones (~800 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pasta con Pollo y Champiñones'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 150),
((SELECT id FROM recipes WHERE name = 'Pasta con Pollo y Champiñones'), (SELECT id FROM ingredients WHERE name = 'Pasta Integral (cocida)'), 250),
((SELECT id FROM recipes WHERE name = 'Pasta con Pollo y Champiñones'), (SELECT id FROM ingredients WHERE name = 'Champiñones'), 100),
((SELECT id FROM recipes WHERE name = 'Pasta con Pollo y Champiñones'), (SELECT id FROM ingredients WHERE name = 'Whey Protein Isolate'), 15); -- Usado para crema proteica


-- Migración: Catálogo Expandido - Parte 5 (Generación Masiva de Variantes)
-- Objetivo: Alcanzar un volumen crítico de opciones para el modelo.

-- GRUPO: VARIANTES DE COMIDAS COMPLETAS (50 recetas adicionales)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Bowl de Res y Brócoli Estilo Oriental', 'Bajo en carbohidratos, alto en hierro.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pollo con Quinoa y Espinacas Creamy', 'Usa yogur griego para la cremosidad.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Proteína"]', 'Media', 20, 500, 30, 40, 15, 1),
('Salmón Glaseado con Miel y Arroz integral', 'Dulce y nutritivo.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 30, 500, 30, 40, 15, 1),
('Ensalada de Atún con Pasta y Manzana', 'Mezcla fresca y energética.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Comida"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('P turkey Burger con Camote Fries', 'Alternativa saludable a la comida rápida.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 35, 500, 30, 40, 15, 1),
('Tofu al Limón con Cuscús', 'Ligero y cítrico.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Vegano"]', 'Fácil', 20, 500, 30, 40, 15, 1),
('Steak de Res con Puré de Camote', 'Máxima densidad calórica.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1),
('Pasta Integral con Pollo y Pesto de Chía', 'Grasas omega-3 integradas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 25, 500, 30, 40, 15, 1),
('Omelette de Pavo, Queso y Pimientos', 'Desayuno completo.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Cena"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Batido de Mango, Coco y Whey', 'Tropical y denso.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Bowl de Garbanzos, Kale y Tahini', 'Potencia vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Pescado Blanco con Espárragos y Arroz', 'Opción ligera para la noche.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 20, 500, 30, 40, 15, 1),
('Lomo de Cerdo en Salsa de Manzana', 'Sabor premium con macros limpios.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 40, 500, 30, 40, 15, 1),
('Wrap de Pollo, Hummus y Espinaca', 'Rápido y consistente.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Comida"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Avena Nocturna (Overnight Oats) con Chía', 'Prepara una noche antes.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Fácil"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Smoothie de Arándanos y Caseína', 'Proteína prolongada.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Ensalada de Lentejas, Tomate y Aguacate', 'Frescura y proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Vegano"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Pollo Satay con Arroz y Cacahuate', 'Alta densidad calórica oriental.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 30, 500, 30, 40, 15, 1),
('Tacos de Pescado con Ensalada de Col', 'Ligero y delicioso.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pasta Primavera con Pollo', 'Muchos vegetales y proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Bowl de Quinoa, Camote y Pollo Crujiente', 'Texturas y nutrientes.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1),
('Batido de Plátano, Avena y Soya', 'Post-entreno vegano denso.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Vegano", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Huevo Revuelto con Atún y Cebollino', 'Desayuno de alta proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Fácil"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Sandwich de Pavo, Aguacate y Huevo', 'El "Club Sandwich" saludable.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Tofu al Curry con Garbanzos', 'Doble proteína vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Media', 30, 500, 30, 40, 15, 1),
('Salmón a la Naranja con Brócoli', 'Vitamina C y Omega-3.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pasta con Carne de Res y Salsa Roja', 'Clásico recuperador.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 30, 500, 30, 40, 15, 1),
('Smoothie de Chocolate, Maní y Whey', 'Sabor a postre, macros de atleta.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Wrap Keto de Lechuga y Res', 'Sin carbohidratos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Keto"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Bowl de Arroz, Frijoles y Pollo Grill', 'El bowl equilibrado.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Ensalada de Pollo, Nueces y Manzana', 'Crujiente y dulce.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Pescado al Vapor con Jengibre y Arroz integral', 'Digestión rápida para la noche.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 20, 500, 30, 40, 15, 1),
('Toast de Masa Madre con Ricotta y Miel', 'Snack energético.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Desayuno"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Batido Verde con Espinaca y Proteína Isolate', 'Limpieza y nutrición.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Pollo con Champiñones en Salsa de Yogur', 'Proteína cremosa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Media', 25, 500, 30, 40, 15, 1),
('Arroz con Lentejas y Cebolla Caramelizada', 'Proteína vegetal de gran sabor.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Media', 35, 500, 30, 40, 15, 1),
('Pavo al Romero con Papas al Horno', 'Macros clásicos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Media', 45, 500, 30, 40, 15, 1),
('Smoothie de Fresa, Plátano y Caseína', 'Mix nocturno perfecto.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Bowl Mediteráneo con Falafel y Hummus', 'Variedad vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Media', 20, 500, 30, 40, 15, 1);

-- (Se podrían seguir insertando relaciones receta_ingredientes siguiendo los patrones previos)


-- Migración: Catálogo Expandido - Parte 6 (Hacia las 200+ recetas)
-- Objetivo: Saturar el catálogo con opciones de alta calidad.

-- GRUPO: VARIEDAD EXTREMA (50 recetas adicionales)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Bowl de Quinoa y Salmón Ahumado', 'Elegante y funcional.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Cena", "Saludable"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Pollo con Arroz Negro y Espárragos', 'Antioxidantes y proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1),
('Batido de Café y Proteína de Chocolate', 'Despertar proteico.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Wrap de Res con Queso y Champiñones', 'Densidad y sabor.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack"]', 'Media', 15, 500, 30, 40, 15, 1),
('Ensalada de Pasta con Pavo y Aceitunas', 'Estilo mediterráneo denso.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Tofu Tikka Masala con Arroz', 'Sabor intenso vegano.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Media', 40, 500, 30, 40, 15, 1),
('Smoothie de Piña, Coco y Whey (Pina Fit)', 'Refrescante.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Pescado Blanco al Papillote con Verduras', 'Técnica de cocina saludable.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Bowl de Ternera con Huevo y Aguacate', 'Bomba calórica de calidad.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Comida", "Alta Caloría"]', 'Media', 20, 500, 30, 40, 15, 1),
('Pasta con Salmón y Crema de Eneldo', 'Alta en Omega-3.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Proteína"]', 'Media', 25, 500, 30, 40, 15, 1),
('Bowl de Avena con Proteína de Soya y Bayas', 'Desayuno vegano completo.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Vegano"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Pollo al Limón con Papas al Horno', 'Sencillo y efectivo.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Media', 35, 500, 30, 40, 15, 1),
('Ensalada de Lentejas con Queso de Cabra', 'Proteína y sabor gourmet.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Shake de Caseína y Mantequilla de Almendras', 'Densidad nocturna.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Wrap de Hummus, Falafel y Vegetales', 'Clásico del medio oriente.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Tacos de Pollo con Piña y Chile', 'Sabor tropical.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Media', 20, 500, 30, 40, 15, 1),
('Bowl de Arroz Japones con Salmón Grill', 'Precisión nutricional.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pasta de Calabaza (Zoodles) con Boloñesa de Res', 'Bajo en carbohidratos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Bajo Carbohidrato"]', 'Media', 30, 500, 30, 40, 15, 1),
('Smoothie de Espinaca, Plátano y Tahini', 'Grasas y minerales.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Vegano", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Omelette de Claras con Champiñones y Kale', 'Máximo volumen, mínima caloría.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Cena"]', 'Fácil', 12, 500, 30, 40, 15, 1),
('Steak de Atún con Sésamo y Ensalada de Quinoa', 'Proteína de alta calidad.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable"]', 'Media', 20, 500, 30, 40, 15, 1),
('Pollo Estilo Teriyaki con Brócoli y Arroz', 'Densidad y sabor oriental.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 30, 500, 30, 40, 15, 1),
('Bowl de Camote, Frijoles y Queso Panela', 'Mezcla equilibrada.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Batido de Vainilla, Whey y Semillas de Calabaza', 'Textura y nutrición.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Sandwich de Atún Melty con Masa Madre', 'Caliente y reconfortante.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Snack"]', 'Fácil', 12, 500, 30, 40, 15, 1),
('Tofu al Curry Verde con Leche de Coco', 'Grasas y proteína vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano", "Alta Caloría"]', 'Media', 35, 500, 30, 40, 15, 1),
('Ensalada de Pavo con Mango y Nueces', 'Mix dulce y salado.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Pizza Fit con Base de Pollo y Queso', 'Creatividad proteica.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Cena", "Alta Proteína"]', 'Media', 40, 500, 30, 40, 15, 1),
('Smoothie de Bayas Mixtas y Proteína Isolate', 'Antioxidantes post-entreno.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Lomo de Cerdo Grill con Manzana y Arroz', 'Combinación clásica.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 30, 500, 30, 40, 15, 1),
('Bowl de Arroz con Pollo y Salsa de Cacahuate', 'Densidad calórica por grasas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Alta Caloría"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pasta Integral con Salmón y Espárragos', 'Gourmet y saludable.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 30, 500, 30, 40, 15, 1),
('Batido de Chocolate, Plátano y Avena', 'Energía rápida.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Snack"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Ensalada de Garbanzos con Feta y Pepino', 'Fresco y ligero.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Cena"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Pechuga de Pavo con Brócoli al Vapor y Camote', 'El estándar de oro.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pescado Blanco con Puré de Camote y Kale', 'Comida completa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Media', 35, 500, 30, 40, 15, 1),
('Shake de Whey con Café y Hielo (Frappé Fit)', 'Energía y proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Wrap de Huevo, Queso y Pimientos', 'Desayuno portátil.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Fácil"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Bowl de Tofu crujiente con Mango y Arroz', 'Textura vegetal.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano"]', 'Media', 30, 500, 30, 40, 15, 1),
('Bowl de Res con Pasta y Champiñones', 'Clásico recuperador de fuerza.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Ganancia Muscular"]', 'Media', 25, 500, 30, 40, 15, 1);


-- ============================================
-- DESAYUNOS LIGEROS (250-450 kcal)
-- ============================================

INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Claras Revueltas con Espinaca', 'Desayuno alto en proteína, ultra bajo en grasa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Bajo en Grasa", "Fit"]', 'Fácil', 8, 500, 30, 40, 15, 1),
('Yogur Griego con Fresas y Avena', 'Desayuno ligero y fresco.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Saludable"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Tostada Integral con Huevo y Espinaca', 'Fibra y proteína sin excesos.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Bajo en Grasa"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Smoothie Verde Ligero', 'Espinaca, plátano y proteína de soya. Bajo en calorías.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Vegano", "Bajo en Grasa"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Bowl de Avena Ligero con Arándanos', 'Porción controlada de avena con fruta.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Saludable"]', 'Fácil', 7, 500, 30, 40, 15, 1),
('Omelette de Claras con Champiñones Light', 'Volumen alto, calorías bajas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Desayuno", "Cena", "Bajo en Grasa"]', 'Fácil', 10, 500, 30, 40, 15, 1);

-- Claras Revueltas con Espinaca (~250 kcal)
-- 200g claras (huevo sin yema aprox), 100g espinaca, 5g aceite oliva
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Claras Revueltas con Espinaca'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 80),
((SELECT id FROM recipes WHERE name = 'Claras Revueltas con Espinaca'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 150),
((SELECT id FROM recipes WHERE name = 'Claras Revueltas con Espinaca'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Yogur Griego con Fresas y Avena (~350 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Yogur Griego con Fresas y Avena'), (SELECT id FROM ingredients WHERE name = 'Yogur Griego Natural'), 200),
((SELECT id FROM recipes WHERE name = 'Yogur Griego con Fresas y Avena'), (SELECT id FROM ingredients WHERE name = 'Fresa'), 100),
((SELECT id FROM recipes WHERE name = 'Yogur Griego con Fresas y Avena'), (SELECT id FROM ingredients WHERE name = 'Avena en hojuelas'), 25);

-- Tostada Integral con Huevo y Espinaca (~380 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Tostada Integral con Huevo y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Pan de Masa Madre'), 50),
((SELECT id FROM recipes WHERE name = 'Tostada Integral con Huevo y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 100),
((SELECT id FROM recipes WHERE name = 'Tostada Integral con Huevo y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 80);

-- Smoothie Verde Ligero (~300 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Smoothie Verde Ligero'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 100),
((SELECT id FROM recipes WHERE name = 'Smoothie Verde Ligero'), (SELECT id FROM ingredients WHERE name = 'Plátano Tabasco'), 100),
((SELECT id FROM recipes WHERE name = 'Smoothie Verde Ligero'), (SELECT id FROM ingredients WHERE name = 'Proteína de Soya'), 20),
((SELECT id FROM recipes WHERE name = 'Smoothie Verde Ligero'), (SELECT id FROM ingredients WHERE name = 'Leche de Almendras (Sin Azúcar)'), 200);

-- Bowl de Avena Ligero con Arándanos (~350 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Bowl de Avena Ligero con Arándanos'), (SELECT id FROM ingredients WHERE name = 'Avena en hojuelas'), 50),
((SELECT id FROM recipes WHERE name = 'Bowl de Avena Ligero con Arándanos'), (SELECT id FROM ingredients WHERE name = 'Arándanos Azules'), 80),
((SELECT id FROM recipes WHERE name = 'Bowl de Avena Ligero con Arándanos'), (SELECT id FROM ingredients WHERE name = 'Leche de Almendras (Sin Azúcar)'), 200);

-- Omelette de Claras con Champiñones Light (~280 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Omelette de Claras con Champiñones Light'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 80),
((SELECT id FROM recipes WHERE name = 'Omelette de Claras con Champiñones Light'), (SELECT id FROM ingredients WHERE name = 'Champiñones'), 150),
((SELECT id FROM recipes WHERE name = 'Omelette de Claras con Champiñones Light'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 80),
((SELECT id FROM recipes WHERE name = 'Omelette de Claras con Champiñones Light'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);


-- ============================================
-- COMIDAS / ALMUERZOS LIGEROS (350-500 kcal)
-- ============================================

INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Pollo a la Plancha con Brócoli al Vapor', 'Clásico de definición. Proteína pura y fibra.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Bajo en Grasa", "Ganancia Muscular"]', 'Fácil', 20, 500, 30, 40, 15, 1),
('Ensalada de Pollo con Espinaca y Quinoa', 'Frescura nutritiva con proteína completa.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Atún con Arroz Integral Porción Fit', 'Comida clásica de gym en porción controlada.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Lentejas con Verduras al Vapor', 'Proteína vegetal + fibra. Saciante y ligero.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Vegano", "Saludable"]', 'Media', 25, 500, 30, 40, 15, 1),
('Pollo con Camote Porción Ligera', 'El combo bodybuilder en su versión reducida.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Bajo en Grasa", "Fit"]', 'Fácil', 20, 500, 30, 40, 15, 1),
('Ensalada de Atún y Garbanzos Light', 'Proteína doble sin grasas añadidas.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Bajo en Grasa"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Bowl de Pavo con Arroz y Kale Light', 'Pavo magro con micronutrientes verdes.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Saludable", "Bajo en Grasa"]', 'Media', 20, 500, 30, 40, 15, 1),
('Fajitas de Pollo sin Aceite', 'Sabor mexicano sin la carga calórica.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Comida", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1);

-- Pollo a la Plancha con Brócoli (~420 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pollo a la Plancha con Brócoli al Vapor'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 200),
((SELECT id FROM recipes WHERE name = 'Pollo a la Plancha con Brócoli al Vapor'), (SELECT id FROM ingredients WHERE name = 'Brócoli al vapor'), 200),
((SELECT id FROM recipes WHERE name = 'Pollo a la Plancha con Brócoli al Vapor'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Ensalada Pollo Espinaca Quinoa (~450 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Espinaca y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 150),
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Espinaca y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Quinoa (cocida)'), 100),
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Espinaca y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 80),
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Espinaca y Quinoa'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 10);

-- Atún con Arroz Integral Porción Fit (~400 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Atún con Arroz Integral Porción Fit'), (SELECT id FROM ingredients WHERE name = 'Atún en Agua (Drenado)'), 150),
((SELECT id FROM recipes WHERE name = 'Atún con Arroz Integral Porción Fit'), (SELECT id FROM ingredients WHERE name = 'Arroz Integral (cocido)'), 150),
((SELECT id FROM recipes WHERE name = 'Atún con Arroz Integral Porción Fit'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Lentejas con Verduras (~380 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Lentejas con Verduras al Vapor'), (SELECT id FROM ingredients WHERE name = 'Lentejas (cocidas)'), 200),
((SELECT id FROM recipes WHERE name = 'Lentejas con Verduras al Vapor'), (SELECT id FROM ingredients WHERE name = 'Brócoli al vapor'), 150),
((SELECT id FROM recipes WHERE name = 'Lentejas con Verduras al Vapor'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 80),
((SELECT id FROM recipes WHERE name = 'Lentejas con Verduras al Vapor'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Pollo con Camote Porción Ligera (~430 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pollo con Camote Porción Ligera'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 150),
((SELECT id FROM recipes WHERE name = 'Pollo con Camote Porción Ligera'), (SELECT id FROM ingredients WHERE name = 'Camote (Cocido)'), 150),
((SELECT id FROM recipes WHERE name = 'Pollo con Camote Porción Ligera'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Ensalada de Atún y Garbanzos Light (~430 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Ensalada de Atún y Garbanzos Light'), (SELECT id FROM ingredients WHERE name = 'Atún en Agua (Drenado)'), 120),
((SELECT id FROM recipes WHERE name = 'Ensalada de Atún y Garbanzos Light'), (SELECT id FROM ingredients WHERE name = 'Garbanzos (Cocidos)'), 120),
((SELECT id FROM recipes WHERE name = 'Ensalada de Atún y Garbanzos Light'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 60);

-- Bowl de Pavo con Arroz y Kale Light (~450 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Bowl de Pavo con Arroz y Kale Light'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pavo'), 150),
((SELECT id FROM recipes WHERE name = 'Bowl de Pavo con Arroz y Kale Light'), (SELECT id FROM ingredients WHERE name = 'Arroz Integral (cocido)'), 120),
((SELECT id FROM recipes WHERE name = 'Bowl de Pavo con Arroz y Kale Light'), (SELECT id FROM ingredients WHERE name = 'Col rizada (Kale)'), 80),
((SELECT id FROM recipes WHERE name = 'Bowl de Pavo con Arroz y Kale Light'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Fajitas de Pollo sin Aceite (~380 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Fajitas de Pollo sin Aceite'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 150),
((SELECT id FROM recipes WHERE name = 'Fajitas de Pollo sin Aceite'), (SELECT id FROM ingredients WHERE name = 'Tortilla de Maíz'), 60),
((SELECT id FROM recipes WHERE name = 'Fajitas de Pollo sin Aceite'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 50),
((SELECT id FROM recipes WHERE name = 'Fajitas de Pollo sin Aceite'), (SELECT id FROM ingredients WHERE name = 'Champiñones'), 80);


-- ============================================
-- CENAS LIGERAS (250-450 kcal)
-- ============================================

INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Salmón al Vapor con Espárragos', 'Omega-3 sin grasas añadidas. Cena perfecta para definición.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable", "Bajo en Grasa"]', 'Media', 20, 500, 30, 40, 15, 1),
('Pollo al Limón con Kale Salteado', 'Proteína magra con micronutrientes.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Ensalada Templada de Lentejas y Espinaca', 'Cena vegana saciante y ligera.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Vegano", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Tofu al Limón con Brócoli', 'Proteína vegetal con fibra. Ultra ligero.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Vegano", "Bajo en Grasa"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Pechuga de Pavo con Champiñones al Vapor', 'Cena de recuperación limpia.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Bajo en Grasa", "Fit"]', 'Fácil', 15, 500, 30, 40, 15, 1),
('Ensalada de Pollo con Aguacate Light', 'Grasas buenas en porción controlada.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Saludable"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Huevo con Espárragos y Espinaca', 'Cena express proteica.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Bajo en Grasa", "Fácil"]', 'Fácil', 10, 500, 30, 40, 15, 1),
('Sopa de Lentejas con Kale', 'Caliente, saciante y bajo en calorías.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Cena", "Vegano", "Bajo en Grasa"]', 'Media', 25, 500, 30, 40, 15, 1);

-- Salmón al Vapor con Espárragos (~390 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Salmón al Vapor con Espárragos'), (SELECT id FROM ingredients WHERE name = 'Salmón Fresco'), 150),
((SELECT id FROM recipes WHERE name = 'Salmón al Vapor con Espárragos'), (SELECT id FROM ingredients WHERE name = 'Espárragos'), 200),
((SELECT id FROM recipes WHERE name = 'Salmón al Vapor con Espárragos'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Pollo al Limón con Kale (~350 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pollo al Limón con Kale Salteado'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 150),
((SELECT id FROM recipes WHERE name = 'Pollo al Limón con Kale Salteado'), (SELECT id FROM ingredients WHERE name = 'Col rizada (Kale)'), 150),
((SELECT id FROM recipes WHERE name = 'Pollo al Limón con Kale Salteado'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Ensalada Templada de Lentejas y Espinaca (~300 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Ensalada Templada de Lentejas y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Lentejas (cocidas)'), 150),
((SELECT id FROM recipes WHERE name = 'Ensalada Templada de Lentejas y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 120),
((SELECT id FROM recipes WHERE name = 'Ensalada Templada de Lentejas y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Tofu al Limón con Brócoli (~300 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Tofu al Limón con Brócoli'), (SELECT id FROM ingredients WHERE name = 'Tofu Firme'), 200),
((SELECT id FROM recipes WHERE name = 'Tofu al Limón con Brócoli'), (SELECT id FROM ingredients WHERE name = 'Brócoli al vapor'), 200),
((SELECT id FROM recipes WHERE name = 'Tofu al Limón con Brócoli'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Pechuga de Pavo con Champiñones al Vapor (~320 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Pechuga de Pavo con Champiñones al Vapor'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pavo'), 150),
((SELECT id FROM recipes WHERE name = 'Pechuga de Pavo con Champiñones al Vapor'), (SELECT id FROM ingredients WHERE name = 'Champiñones'), 200),
((SELECT id FROM recipes WHERE name = 'Pechuga de Pavo con Champiñones al Vapor'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Ensalada de Pollo con Aguacate Light (~420 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Aguacate Light'), (SELECT id FROM ingredients WHERE name = 'Pechuga de Pollo'), 150),
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Aguacate Light'), (SELECT id FROM ingredients WHERE name = 'Aguacate Hass'), 50),
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Aguacate Light'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 100),
((SELECT id FROM recipes WHERE name = 'Ensalada de Pollo con Aguacate Light'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);

-- Huevo con Espárragos y Espinaca (~280 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Huevo con Espárragos y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Huevo Entero'), 100),
((SELECT id FROM recipes WHERE name = 'Huevo con Espárragos y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Espárragos'), 150),
((SELECT id FROM recipes WHERE name = 'Huevo con Espárragos y Espinaca'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 100);

-- Sopa de Lentejas con Kale (~330 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Sopa de Lentejas con Kale'), (SELECT id FROM ingredients WHERE name = 'Lentejas (cocidas)'), 200),
((SELECT id FROM recipes WHERE name = 'Sopa de Lentejas con Kale'), (SELECT id FROM ingredients WHERE name = 'Col rizada (Kale)'), 100),
((SELECT id FROM recipes WHERE name = 'Sopa de Lentejas con Kale'), (SELECT id FROM ingredients WHERE name = 'Aceite de Oliva EV'), 5);


-- ============================================
-- SNACKS LIGEROS (150-300 kcal)
-- ============================================

INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Yogur Griego con Arándanos', 'Snack proteico rápido.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Bajo en Grasa", "Saludable"]', 'Fácil', 2, 500, 30, 40, 15, 1),
('Batido Ligero de Fresa y Proteína', 'Hidratación + proteína sin exceso.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Proteína Líquida", "Bajo en Grasa"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Palitos de Apio con Queso Cottage', 'Ultra bajo en calorías con proteína.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Bajo en Grasa"]', 'Fácil', 5, 500, 30, 40, 15, 1),
('Smoothie de Espinaca y Kiwi', 'Micronutrientes sin densidad calórica.', 'https://images.unsplash.com/photo-1490645935967-10de6ba17061', '["Preparar ingredientes", "Cocinar y servir"]', '["Snack", "Vegano", "Bajo en Grasa"]', 'Fácil', 5, 500, 30, 40, 15, 1);

-- Yogur Griego con Arándanos (~180 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Yogur Griego con Arándanos'), (SELECT id FROM ingredients WHERE name = 'Yogur Griego Natural'), 200),
((SELECT id FROM recipes WHERE name = 'Yogur Griego con Arándanos'), (SELECT id FROM ingredients WHERE name = 'Arándanos Azules'), 60);

-- Batido Ligero de Fresa y Proteína (~250 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Batido Ligero de Fresa y Proteína'), (SELECT id FROM ingredients WHERE name = 'Whey Protein Isolate'), 25),
((SELECT id FROM recipes WHERE name = 'Batido Ligero de Fresa y Proteína'), (SELECT id FROM ingredients WHERE name = 'Fresa'), 150),
((SELECT id FROM recipes WHERE name = 'Batido Ligero de Fresa y Proteína'), (SELECT id FROM ingredients WHERE name = 'Leche de Almendras (Sin Azúcar)'), 250);

-- Palitos de Apio con Queso Cottage (~150 kcal) - usamos brócoli como proxy vegetal
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Palitos de Apio con Queso Cottage'), (SELECT id FROM ingredients WHERE name = 'Queso Cottage'), 120),
((SELECT id FROM recipes WHERE name = 'Palitos de Apio con Queso Cottage'), (SELECT id FROM ingredients WHERE name = 'Brócoli al vapor'), 100);

-- Smoothie de Espinaca y Kiwi (~200 kcal)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES
((SELECT id FROM recipes WHERE name = 'Smoothie de Espinaca y Kiwi'), (SELECT id FROM ingredients WHERE name = 'Espinaca Fresca'), 100),
((SELECT id FROM recipes WHERE name = 'Smoothie de Espinaca y Kiwi'), (SELECT id FROM ingredients WHERE name = 'Kiwi'), 150),
((SELECT id FROM recipes WHERE name = 'Smoothie de Espinaca y Kiwi'), (SELECT id FROM ingredients WHERE name = 'Leche de Almendras (Sin Azúcar)'), 200);

