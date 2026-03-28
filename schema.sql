-- PantryPilot: Smart Recipe Finder Schema
-- AlloyDB for PostgreSQL

-- ============================================
-- STEP 1: Enable required extensions
-- ============================================

CREATE EXTENSION IF NOT EXISTS google_ml_integration CASCADE;
CREATE EXTENSION IF NOT EXISTS vector;

-- ============================================
-- STEP 2: Grant permissions
-- ============================================

GRANT EXECUTE ON FUNCTION embedding TO postgres;

-- ============================================
-- STEP 3: Register Gemini model in AlloyDB
-- (Replace <<YOUR_PROJECT_ID>> with your GCP project ID)
-- ============================================

CALL google_ml.create_model(
   model_id => 'gemini-3-flash-preview',
   model_request_url => 'https://aiplatform.googleapis.com/v1/projects/responsive-amp-438114-j0/locations/global/publishers/google/models/gemini-3-flash-preview:generateContent',
   model_qualified_name => 'gemini-3-flash-preview',
   model_provider => 'google',
   model_type => 'llm',
   model_auth_type => 'alloydb_service_agent_iam'
);

-- ============================================
-- STEP 4: Create tables
-- ============================================

CREATE TABLE IF NOT EXISTS recipes (
    recipe_id SERIAL PRIMARY KEY,
    name VARCHAR(200) NOT NULL,
    cuisine VARCHAR(50) NOT NULL,
    meal_type VARCHAR(30) NOT NULL,          -- breakfast, lunch, dinner, snack, dessert
    diet_type VARCHAR(30) DEFAULT 'non-veg', -- vegetarian, vegan, non-veg, pescatarian
    difficulty VARCHAR(20) DEFAULT 'medium', -- easy, medium, hard
    cook_time_minutes INT NOT NULL,
    prep_time_minutes INT NOT NULL,
    servings INT DEFAULT 4,
    instructions TEXT,
    image_url VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS ingredients (
    ingredient_id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    category VARCHAR(50) NOT NULL  -- protein, vegetable, dairy, grain, spice, fruit, condiment, oil, legume
);

CREATE TABLE IF NOT EXISTS recipe_ingredients (
    id SERIAL PRIMARY KEY,
    recipe_id INT REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    ingredient_id INT REFERENCES ingredients(ingredient_id) ON DELETE CASCADE,
    quantity VARCHAR(30),
    unit VARCHAR(30)
);

CREATE TABLE IF NOT EXISTS nutrition (
    recipe_id INT PRIMARY KEY REFERENCES recipes(recipe_id) ON DELETE CASCADE,
    calories INT,
    protein_g NUMERIC(6,1),
    carbs_g NUMERIC(6,1),
    fat_g NUMERIC(6,1),
    fiber_g NUMERIC(6,1)
);

-- ============================================
-- STEP 5: Indexes
-- ============================================

CREATE INDEX IF NOT EXISTS idx_recipes_cuisine ON recipes(cuisine);
CREATE INDEX IF NOT EXISTS idx_recipes_diet ON recipes(diet_type);
CREATE INDEX IF NOT EXISTS idx_recipes_meal ON recipes(meal_type);
CREATE INDEX IF NOT EXISTS idx_recipes_difficulty ON recipes(difficulty);
CREATE INDEX IF NOT EXISTS idx_ingredients_category ON ingredients(category);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_recipe ON recipe_ingredients(recipe_id);
CREATE INDEX IF NOT EXISTS idx_recipe_ingredients_ingredient ON recipe_ingredients(ingredient_id);
