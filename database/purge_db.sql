SET session_replication_role = 'replica';

DROP TABLE IF EXISTS meal_plan_days CASCADE;
DROP TABLE IF EXISTS meal_plans CASCADE;
DROP TABLE IF EXISTS recipe_ingredients CASCADE;
DROP TABLE IF EXISTS recipes CASCADE;
DROP TABLE IF EXISTS ingredients CASCADE;
DROP TABLE IF EXISTS patient_restrictions CASCADE;
DROP TABLE IF EXISTS patient_goals CASCADE;
DROP TABLE IF EXISTS patient_measurements CASCADE;
DROP TABLE IF EXISTS nutritionist_patients CASCADE;
DROP TABLE IF EXISTS patients CASCADE;
DROP TABLE IF EXISTS nutritionists CASCADE;

SET session_replication_role = 'origin';