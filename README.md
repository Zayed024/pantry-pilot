# PantryPilot - Smart Recipe Finder

> AI-powered natural language recipe querying using AlloyDB for PostgreSQL

**Use case:** Querying recipe data by ingredients, nutrition, and dietary preferences using natural language.

## What It Does

PantryPilot stores 50 recipes across 8 cuisines in AlloyDB with a multi-table schema:

- **recipes** — name, cuisine, meal type, diet, difficulty, cook/prep time
- **ingredients** — 80+ ingredients with categories (protein, vegetable, dairy, grain, spice, etc.)
- **recipe_ingredients** — junction table linking recipes to ingredients with quantities
- **nutrition** — calories, protein, carbs, fat, fiber per serving

Users type natural language questions like:
- "Show me high protein vegetarian recipes under 30 minutes"
- "Which recipes use chicken?"
- "Compare average calories across cuisines"

Gemini (registered in AlloyDB via `google_ml_integration`) converts the question to SQL, executes it, and returns results — displayed with both the generated SQL and the result table.

## Architecture

```
User (Browser) → Flask API → AlloyDB (google_ml.predict_row → Gemini) → SQL Generation → Query Execution → Results
```

## Setup

### 1. AlloyDB Instance

Follow the codelab to create your AlloyDB cluster and instance. Connect via AlloyDB Studio.

### 2. Run Schema & Seed Data

In AlloyDB Studio (or psql), run in order:

```sql
-- 1. schema.sql  (creates extensions, tables, indexes)
-- 2. Uncomment and run the google_ml.create_model CALL in schema.sql
--    (replace <<YOUR_PROJECT_ID>> with your GCP project ID)
-- 3. seed_data.sql (inserts 50 recipes, 80 ingredients, nutrition data)
```

**Important:** Before running `google_ml.create_model`, grant Vertex AI User role to your AlloyDB service account:

```bash
PROJECT_ID=$(gcloud config get-value project)
gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:service-$(gcloud projects describe $PROJECT_ID --format='value(projectNumber)')@gcp-sa-alloydb.iam.gserviceaccount.com" \
  --role="roles/aiplatform.user"
```

### 3. Configure Environment

```bash
cp .env.example .env
# Edit .env with your AlloyDB connection string
```

### 4. Run

```bash
pip install -r requirements.txt
python app.py
```

Open http://localhost:8080

## Key AlloyDB AI Features Used

- `google_ml_integration` extension — enables ML model calls from SQL
- `google_ml.create_model()` — registers Gemini 3 Flash inside AlloyDB
- `google_ml.predict_row()` — calls Gemini from SQL to convert natural language → SQL query
- Schema prompt engineering — full table definitions + rules sent to Gemini for accurate SQL generation
