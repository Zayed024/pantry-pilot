# PantryPilot - Smart Recipe Finder

> AI-powered natural language recipe querying using AlloyDB for PostgreSQL

**Live Demo:** https://pantry-pilot-mxbouv7lsa-uk.a.run.app/

**Use case:** Querying recipe data by ingredients, nutrition, and dietary preferences using natural language.

## What It Does

PantryPilot stores 50 recipes across 8 cuisines (Indian, Italian, Mexican, Thai, Japanese, Mediterranean, American, Chinese) in AlloyDB with a multi-table schema:

- **recipes** — name, cuisine, meal type, diet, difficulty, cook/prep time
- **ingredients** — 80+ ingredients with categories (protein, vegetable, dairy, grain, spice, etc.)
- **recipe_ingredients** — junction table linking recipes to ingredients with quantities
- **nutrition** — calories, protein, carbs, fat, fiber per serving

Users type natural language questions like:
- "Show me high protein vegetarian recipes"
- "Which recipes use chicken?"
- "Compare average calories across cuisines"
- "What ingredients do I need for Pad Thai?"

Gemini 3 Flash (registered in AlloyDB via `google_ml_integration`) converts the question to SQL, executes it, and returns results — displayed with both the generated SQL and the result table.

## Architecture

```
User (Browser)
     |
     v
Flask API (Cloud Run)
     |
     v
AlloyDB for PostgreSQL
     |-- google_ml.predict_row() --> Gemini 3 Flash (via Vertex AI)
     |       |
     |       v
     |   Generated SQL
     |       |
     v       v
  Execute SQL query --> Return results to browser
```

## Tech Stack

| Component | Technology |
|-----------|-----------|
| Database | AlloyDB for PostgreSQL |
| AI/ML | Gemini 3 Flash via `google_ml_integration` |
| Backend | Flask (Python 3.12) |
| DB Driver | SQLAlchemy + pg8000 |
| Deployment | Cloud Run + VPC Connector |
| Frontend | Tailwind CSS + Lucide Icons |
| Container | Docker (Alpine Python 3.12) |

## Setup

### 1. AlloyDB Instance

Follow the codelab to create your AlloyDB cluster and instance. Connect via AlloyDB Studio.

### 2. Run Schema & Seed Data

In AlloyDB Studio, run in order:

1. `schema.sql` — creates extensions, tables, indexes, and registers Gemini model
2. `seed_data.sql` — inserts 50 recipes, 80 ingredients, and nutrition data

**Important:** Before running `google_ml.create_model`, grant Vertex AI User role to your AlloyDB service account:

```bash
PROJECT_ID=$(gcloud config get-value project)

gcloud services enable aiplatform.googleapis.com

gcloud projects add-iam-policy-binding $PROJECT_ID \
  --member="serviceAccount:service-$(gcloud projects describe $PROJECT_ID --format='value(projectNumber)')@gcp-sa-alloydb.iam.gserviceaccount.com" \
  --role="roles/aiplatform.user"
```

### 3. Deploy to Cloud Run

```bash
# Edit deploy.sh with your AlloyDB private IP and password
chmod +x deploy.sh
./deploy.sh
```

## Key AlloyDB AI Features Used

- `google_ml_integration` extension — enables ML model calls from SQL
- `google_ml.create_model()` — registers Gemini 3 Flash inside AlloyDB
- `google_ml.predict_row()` — calls Gemini from SQL to convert natural language to SQL
- Schema prompt engineering — full table definitions + rules sent to Gemini for accurate SQL generation

## Project Structure

```
pantry-pilot/
├── app.py              # Flask backend with NL-to-SQL endpoint
├── schema.sql          # AlloyDB schema + Gemini model registration
├── seed_data.sql       # 50 recipes, 80 ingredients, nutrition data
├── deploy.sh           # One-click Cloud Run deployment
├── Dockerfile          # Production container config
├── requirements.txt    # Python dependencies
├── .env.example        # Environment variable template
└── templates/
    └── index.html      # Single-page frontend
```
