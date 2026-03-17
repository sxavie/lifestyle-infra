-- 1. Usuarios y Roles
CREATE TABLE nutritionists (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    professional_license VARCHAR(50) UNIQUE,
    email VARCHAR(150) UNIQUE NOT NULL,
    password_hash VARCHAR(255),
    specialty VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE patients (
    id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    date_of_birth DATE,
    gender VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE nutritionist_patients (
    id SERIAL PRIMARY KEY,
    nutritionist_id INTEGER REFERENCES nutritionists(id) ON DELETE CASCADE,
    patient_id INTEGER REFERENCES patients(id) ON DELETE CASCADE,
    assigned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(nutritionist_id, patient_id)
);

-- 2. Medidas y Objetivos
CREATE TABLE patient_measurements (
    id SERIAL PRIMARY KEY,
    patient_id INTEGER REFERENCES patients(id) ON DELETE CASCADE,
    weight_kg DECIMAL(5,2) NOT NULL,
    height_cm DECIMAL(5,1) NOT NULL,
    fat_percentage DECIMAL(4,1),
    muscle_mass_kg DECIMAL(5,2),
    physical_activity_level DECIMAL(3,2),
    measured_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE patient_goals (
    id SERIAL PRIMARY KEY,
    patient_id INTEGER REFERENCES patients(id) ON DELETE CASCADE,
    maintenance_calories INTEGER NOT NULL,
    target_type VARCHAR(50), -- 'Gain Muscle', 'Lose Fat', 'Maintain'
    intensity_level VARCHAR(50), -- 'Conservative', 'Moderate', 'Intense'
    calculated_daily_target INTEGER,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE(patient_id)
);

CREATE TABLE patient_restrictions (
    id SERIAL PRIMARY KEY,
    patient_id INTEGER REFERENCES patients(id) ON DELETE CASCADE,
    allergies JSONB,
    disliked_foods JSONB,
    num_meals_per_day INTEGER DEFAULT 3
);

-- 3. Catálogo Nutricional
CREATE TABLE ingredients (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    calories_per_100g DECIMAL(10,2) NOT NULL,
    protein_per_100g DECIMAL(10,2) NOT NULL,
    carbs_per_100g DECIMAL(10,2) NOT NULL,
    fat_per_100g DECIMAL(10,2) NOT NULL,
    is_allergen BOOLEAN DEFAULT FALSE,
    allergen_type VARCHAR(50),
    base_unit VARCHAR(10) DEFAULT 'g',
    measure_equivalences JSONB
);

CREATE TABLE recipes (
    id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    image_url TEXT,
    instructions JSONB, -- Almacena el array de pasos de la receta
    tags JSONB, 
    difficulty_level VARCHAR(50),
    prep_time_mins INTEGER,
    total_calories DECIMAL(10,2),
    total_protein DECIMAL(10,2),
    total_carbs DECIMAL(10,2),
    total_fat DECIMAL(10,2),
    created_by_nutritionist_id INTEGER REFERENCES nutritionists(id)
);

CREATE TABLE recipe_ingredients (
    id SERIAL PRIMARY KEY,
    recipe_id INTEGER REFERENCES recipes(id) ON DELETE CASCADE,
    ingredient_id INTEGER REFERENCES ingredients(id),
    measure_name VARCHAR(100) DEFAULT 'g',
    measure_amount DECIMAL(10,2) DEFAULT 0,
    amount_grams DECIMAL(10,2) NOT NULL
);

-- 4. Planes y Menús (IA Drafts)
CREATE TABLE meal_plans (
    id SERIAL PRIMARY KEY,
    patient_id INTEGER REFERENCES patients(id),
    nutritionist_id INTEGER REFERENCES nutritionists(id),
    status VARCHAR(20) DEFAULT 'draft',
    plan_data JSONB, -- Almacena el estructura completa del plan (días, comidas, macros)
    total_avg_calories INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE meal_plan_days (
    id SERIAL PRIMARY KEY,
    plan_id INTEGER REFERENCES meal_plans(id) ON DELETE CASCADE,
    day_number INTEGER,
    meal_type VARCHAR(50), 
    recipe_id INTEGER REFERENCES recipes(id),
    is_confirmed BOOLEAN DEFAULT FALSE
);