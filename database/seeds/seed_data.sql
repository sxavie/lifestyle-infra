-- 1. Nutricionista y Paciente
INSERT INTO nutritionists (first_name, last_name, professional_license, email, password_hash, specialty)
VALUES ('Monserrat', 'Alvarez', 'CN-12345678', 'malvarez@lifestyle.com', 'ef92b778bafe771e89245b89ecbc08a44a4e166c06659911881f383d4473e94f', 'Nutrición Deportiva');

INSERT INTO patients (first_name, last_name, email, date_of_birth, gender)
VALUES 
('Juan', 'Pérez', 'juan.perez@example.com', '1995-05-15', 'Male'),
('María', 'González', 'maria.gonzalez@example.com', '1990-08-22', 'Female'),
('Carlos', 'López', 'carlos.lopez@example.com', '1985-11-03', 'Male'),
('Ana', 'Martínez', 'ana.martinez@example.com', '2000-02-14', 'Female');

INSERT INTO nutritionist_patients (nutritionist_id, patient_id) VALUES 
(1, 1), (1, 2), (1, 3), (1, 4);

-- 2. Historial de Medidas (Juan Pérez - ID 1) - Registros adicionales
INSERT INTO patient_measurements (patient_id, weight_kg, height_cm, fat_percentage, muscle_mass_kg, physical_activity_level, measured_at)
VALUES 
(1, 90.0, 180.0, 25.0, 35.0, 1.375, '2023-01-10 09:00:00'),
(1, 88.0, 180.0, 23.5, 36.5, 1.550, '2023-04-12 09:30:00'),
(1, 86.5, 180.0, 21.0, 38.0, 1.550, '2023-08-15 10:00:00'),
(1, 85.0, 180.0, 18.5, 40.0, 1.725, '2023-12-01 08:45:00'); -- Actual

-- Medidas iniciales para nuevos pacientes
INSERT INTO patient_measurements (patient_id, weight_kg, height_cm, physical_activity_level)
VALUES 
(2, 65.0, 165.0, 1.375),
(3, 80.0, 175.0, 1.2),
(4, 55.0, 160.0, 1.55);

-- 3. Objetivos (Basados en Ecuación Mifflin-St Jeor + Factor de Actividad + Estrategia)
INSERT INTO patient_goals (patient_id, maintenance_calories, target_type, intensity_level, calculated_daily_target)
VALUES 
-- Juan (85kg, 180cm, 31a, TDEE ~3150). Gain Muscle Intense (+20%) = 3780
(1, 3150, 'Gain Muscle', 'Intense', 3780),
-- Maria (65kg, 165cm, 36a, TDEE ~1840). Lose Fat Moderate (-20%) = 1470
(2, 1840, 'Lose Fat', 'Moderate', 1470),
-- Carlos (80kg, 175cm, 41a, TDEE ~2030). Lose Fat Intense (-30%) = 1420
(3, 2030, 'Lose Fat', 'Intense', 1420),
-- Ana (55kg, 160cm, 26a, TDEE ~1950). Gain Muscle Conservative (+5%) = 2050
(4, 1950, 'Gain Muscle', 'Conservative', 2050);

-- 4. Restricciones
INSERT INTO patient_restrictions (patient_id, allergies, disliked_foods, num_meals_per_day)
VALUES 
(1, '["mariscos"]', '["tomate"]', 5),
(2, '["lacteos"]', '["cebolla"]', 4),
(3, '[]', '[]', 3),
(4, '["frutos secos"]', '["pescado"]', 5);

-- 5. Catálogo de 20 Ingredientes Clave (Base 100g)
INSERT INTO ingredients (name, calories_per_100g, protein_per_100g, carbs_per_100g, fat_per_100g, is_allergen, allergen_type, measure_equivalences) VALUES
('Pechuga de Pollo', 165, 31, 0, 3.6, false, null, '{"porcion": 100}'),
('Salmón Fresco', 208, 20, 0, 13, true, 'pescado', '{"porcion": 100}'),
('Carne de Res (90/10)', 176, 20, 0, 10, false, null, '{"porcion": 100}'),
('Huevo Entero', 155, 13, 1.1, 11, true, 'huevo', '{"pieza": 50}'),
('Yogur Griego Natural', 59, 10, 3.6, 0.4, true, 'lacteos', '{"taza": 245}'),
('Queso Panela', 266, 18, 3.5, 20, true, 'lacteos', '{"rebanada": 30}'),
('Arroz Integral (cocido)', 111, 2.6, 23, 0.9, false, null, '{"taza": 195}'),
('Quinoa (cocida)', 120, 4.4, 21, 1.9, false, null, '{"taza": 185}'),
('Pasta Integral (cocida)', 124, 5.3, 27, 0.5, false, null, '{"taza": 140}'),
('Avena en hojuelas', 389, 16.9, 66, 6.9, false, null, '{"taza": 80}'),
('Pan de Masa Madre', 247, 9, 49, 1, true, 'gluten', '{"rebanada": 40}'),
('Aguacate Hass', 160, 2, 8.5, 15, false, null, '{"pieza": 150}'),
('Mantequilla de Maní', 588, 25, 20, 50, true, 'maní', '{"cucharada": 16}'),
('Almendras', 579, 21, 22, 50, true, 'frutos secos', '{"puñado": 30}'),
('Aceite de Oliva EV', 884, 0, 0, 100, false, null, '{"cucharada": 14}'),
('Lentejas (cocidas)', 116, 9, 20, 0.4, false, null, '{"taza": 198}'),
('Plátano Tabasco', 89, 1.1, 23, 0.3, false, null, '{"pieza": 120}'),
('Arándanos Azules', 57, 0.7, 14, 0.3, false, null, '{"taza": 148}'),
('Espinaca Fresca', 23, 2.9, 3.6, 0.4, false, null, '{"taza": 30}'),
('Brócoli al vapor', 34, 2.8, 7, 0.4, false, null, '{"taza": 156}');

-- 6. Recetas Multitag (Diferentes momentos del día)
INSERT INTO recipes (name, description, image_url, instructions, tags, difficulty_level, prep_time_mins, total_calories, total_protein, total_carbs, total_fat, created_by_nutritionist_id) VALUES
('Super Bowl de Avena', 'Desayuno denso con grasas saludables.', 'https://images.unsplash.com/photo-1517673132405-a56a62b18caf', '["Mezclar avena con agua o leche", "Agregar almendras y plátano", "Servir"]', '["Desayuno", "Alta Caloría", "Vegano"]', 'Fácil', 10, 850, 25, 120, 30, 1),
('Pasta Bolognese Power', 'Pasta con carne magra y aceite de oliva.', 'https://images.unsplash.com/photo-1621996346565-e3dbc646d9a9', '["Hervir pasta", "Cocinar carne picada", "Mezclar y agregar aceite"]', '["Comida", "Ganancia Muscular"]', 'Media', 25, 900, 55, 100, 25, 1),
('Ensalada de Salmón y Almendras', 'Proteína de alta calidad con Omega-3.', 'https://images.unsplash.com/photo-1467003909585-2f8a72700288', '["Cocinar salmón a la plancha", "Preparar cama de espinacas", "Agregar salmón y almendras"]', '["Comida", "Cena", "Sin Gluten"]', 'Media', 20, 600, 45, 15, 38, 1),
('Omelette Fit Panela', 'Huevo con espinaca y queso.', 'https://images.unsplash.com/photo-1510693062758-1f635677d24a', '["Batir huevos", "Cocinar en sartén", "Añadir espinaca y queso", "Doblar"]', '["Desayuno", "Cena", "Bajo Carbohidrato"]', 'Fácil', 15, 350, 28, 5, 22, 1);

-- 7. Relaciones Receta-Ingredientes
-- Super Bowl Avena (ID 1): ~850 kcal
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES 
(1, 10, 100), (1, 13, 40), (1, 17, 120), (1, 14, 20); 

-- Pasta Bolognese (ID 2): ~900 kcal
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES 
(2, 9, 250), (2, 3, 200), (2, 15, 15);

-- Omelette Fit Panela (ID 4)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES 
(4, 4, 150), (4, 19, 50), (4, 6, 40);

-- Ensalada de salmón (ID 3)
INSERT INTO recipe_ingredients (recipe_id, ingredient_id, amount_grams) VALUES 
(3, 2, 200), (3, 14, 30), (3, 15, 10);

-- 8. Planes Alimenticios (Ejemplo para Juan Pérez)
INSERT INTO meal_plans (patient_id, nutritionist_id, status, plan_data, total_avg_calories)
VALUES 
(1, 1, 'draft', '{"days": [{"day": 1, "meals": ["Desayuno", "Comida", "Cena"]}]}', 2800),
(1, 1, 'confirmed', '{"days": [{"day": 1, "meals": ["Desayuno", "Comida", "Cena"]}]}', 3350);

INSERT INTO meal_plan_days (plan_id, day_number, meal_type, recipe_id, is_confirmed) VALUES
(1, 1, 'Desayuno', 1, false),
(1, 1, 'Comida', 2, false),
(1, 1, 'Cena', 3, false),
(2, 1, 'Desayuno', 4, true),
(2, 1, 'Comida', 2, true),
(2, 1, 'Cena', 3, true);