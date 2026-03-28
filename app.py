import os
import re
import json
import traceback
from flask import Flask, request, jsonify, render_template
from dotenv import load_dotenv
from sqlalchemy import create_engine, text

load_dotenv()

app = Flask(__name__)

DATABASE_URL = os.getenv("DATABASE_URL")
GEMINI_MODEL_ID = os.getenv("GEMINI_MODEL_ID", "gemini-3-flash-preview")

engine = None

if DATABASE_URL:
    try:
        engine = create_engine(DATABASE_URL, pool_pre_ping=True)
    except Exception as e:
        print(f"DB Init Warning (will retry on first request): {e}")
else:
    print("WARNING: DATABASE_URL not set. API endpoints will return errors.")


# Schema description passed to Gemini for NL-to-SQL generation
SCHEMA_PROMPT = """You are a SQL expert. Given the following PostgreSQL schema, convert the user's natural language question into a single SELECT SQL query.

SCHEMA:
-- recipes table
CREATE TABLE recipes (
    recipe_id SERIAL PRIMARY KEY,
    name VARCHAR(200),
    cuisine VARCHAR(50),           -- Values: Indian, Italian, Mexican, Thai, Japanese, Mediterranean, American, Chinese
    meal_type VARCHAR(30),         -- Values: breakfast, lunch, dinner, snack, dessert
    diet_type VARCHAR(30),         -- Values: vegetarian, vegan, non-veg, pescatarian
    difficulty VARCHAR(20),        -- Values: easy, medium, hard
    cook_time_minutes INT,
    prep_time_minutes INT,
    servings INT,
    instructions TEXT
);

-- ingredients table
CREATE TABLE ingredients (
    ingredient_id SERIAL PRIMARY KEY,
    name VARCHAR(100) UNIQUE,
    category VARCHAR(50)           -- Values: protein, vegetable, dairy, grain, spice, fruit, condiment, oil, legume
);

-- recipe_ingredients (junction table)
CREATE TABLE recipe_ingredients (
    id SERIAL PRIMARY KEY,
    recipe_id INT REFERENCES recipes(recipe_id),
    ingredient_id INT REFERENCES ingredients(ingredient_id),
    quantity VARCHAR(30),
    unit VARCHAR(30)
);

-- nutrition (per serving)
CREATE TABLE nutrition (
    recipe_id INT PRIMARY KEY REFERENCES recipes(recipe_id),
    calories INT,
    protein_g NUMERIC(6,1),
    carbs_g NUMERIC(6,1),
    fat_g NUMERIC(6,1),
    fiber_g NUMERIC(6,1)
);

RULES:
- Return ONLY the SQL query, no explanation, no markdown fences.
- Use only SELECT statements. Never INSERT, UPDATE, DELETE, DROP, or ALTER.
- Use JOINs when the question involves ingredients or nutrition.
- Use ILIKE for text matching.
- Limit results to 25 rows max unless the user specifies otherwise.
- For "total time", compute cook_time_minutes + prep_time_minutes.

QUESTION: """


def extract_sql(response_text):
    """Extract clean SQL from Gemini's response."""
    sql = response_text.strip()
    sql = re.sub(r'^```(?:sql)?\s*', '', sql)
    sql = re.sub(r'\s*```$', '', sql)
    sql = sql.strip().rstrip(";")

    first_word = sql.split()[0].upper() if sql.split() else ""
    if first_word != "SELECT":
        return None
    return sql


@app.route("/")
def home():
    return render_template("index.html")


@app.route("/api/query", methods=["POST"])
def nl_query():
    """
    Accept a natural language question, use Gemini (registered in AlloyDB)
    to generate SQL, execute it, and return results.
    """
    if engine is None:
        return jsonify({"error": "Database not configured. Set DATABASE_URL."}), 500

    data = request.json
    question = data.get("question", "").strip()
    if not question:
        return jsonify({"error": "No question provided"}), 400

    full_prompt = SCHEMA_PROMPT + question

    try:
        with engine.connect() as conn:
            # Step 1: Call Gemini via AlloyDB's google_ml.predict_row to generate SQL
            predict_sql = text("""
                SELECT google_ml.predict_row(
                    model_id => CAST(:model AS VARCHAR),
                    request_body => json_build_object(
                        'contents', json_build_array(
                            json_build_object(
                                'role', 'user',
                                'parts', json_build_array(
                                    json_build_object('text', CAST(:prompt AS TEXT))
                                )
                            )
                        )
                    )::json
                )
            """)
            result = conn.execute(predict_sql, {
                "model": GEMINI_MODEL_ID,
                "prompt": full_prompt,
            })
            raw_response = result.scalar()

            # Parse Gemini response
            if isinstance(raw_response, str):
                raw_response = json.loads(raw_response)

            generated_text = (
                raw_response.get("candidates", [{}])[0]
                .get("content", {})
                .get("parts", [{}])[0]
                .get("text", "")
            )

            generated_sql = extract_sql(generated_text)
            if not generated_sql:
                return jsonify({
                    "error": "Could not generate a valid SELECT query for that question.",
                    "raw_response": generated_text,
                }), 400

            # Step 2: Execute the generated SQL
            exec_result = conn.execute(text(generated_sql))
            columns = list(exec_result.keys())
            rows = []
            for row in exec_result:
                row_dict = {}
                for i, col in enumerate(columns):
                    val = row[i]
                    if hasattr(val, "__float__"):
                        val = float(val)
                    row_dict[col] = val
                rows.append(row_dict)

            conn.commit()

            return jsonify({
                "question": question,
                "generated_sql": generated_sql + ";",
                "columns": columns,
                "rows": rows,
                "count": len(rows),
            })

    except Exception as e:
        print(f"NL Query error: {traceback.format_exc()}")
        return jsonify({
            "error": "Query failed",
            "details": str(e),
            "question": question,
        }), 500


@app.route("/api/recipes", methods=["GET"])
def get_recipes():
    """Browse all recipes with optional filters."""
    if engine is None:
        return jsonify({"error": "Database not configured."}), 500

    cuisine = request.args.get("cuisine")
    diet = request.args.get("diet")
    meal = request.args.get("meal")

    try:
        with engine.connect() as conn:
            where_clauses = []
            params = {}

            if cuisine:
                where_clauses.append("r.cuisine = :cuisine")
                params["cuisine"] = cuisine
            if diet:
                where_clauses.append("r.diet_type = :diet")
                params["diet"] = diet
            if meal:
                where_clauses.append("r.meal_type = :meal")
                params["meal"] = meal

            where_sql = " AND ".join(where_clauses)
            if where_sql:
                where_sql = "WHERE " + where_sql

            query = text(f"""
                SELECT r.recipe_id, r.name, r.cuisine, r.meal_type, r.diet_type,
                       r.difficulty, r.cook_time_minutes, r.prep_time_minutes,
                       r.servings, r.instructions,
                       n.calories, n.protein_g, n.carbs_g, n.fat_g, n.fiber_g
                FROM recipes r
                LEFT JOIN nutrition n ON r.recipe_id = n.recipe_id
                {where_sql}
                ORDER BY r.name
            """)
            result = conn.execute(query, params)

            recipes = []
            for row in result:
                recipes.append({
                    "id": row[0],
                    "name": row[1],
                    "cuisine": row[2],
                    "meal_type": row[3],
                    "diet_type": row[4],
                    "difficulty": row[5],
                    "cook_time": row[6],
                    "prep_time": row[7],
                    "servings": row[8],
                    "instructions": row[9],
                    "calories": float(row[10]) if row[10] else None,
                    "protein": float(row[11]) if row[11] else None,
                    "carbs": float(row[12]) if row[12] else None,
                    "fat": float(row[13]) if row[13] else None,
                    "fiber": float(row[14]) if row[14] else None,
                })

            conn.commit()
            return jsonify(recipes)

    except Exception as e:
        print(f"Error fetching recipes: {traceback.format_exc()}")
        return jsonify({"error": str(e)}), 500


@app.route("/api/recipes/<int:recipe_id>/ingredients", methods=["GET"])
def get_recipe_ingredients(recipe_id):
    """Get ingredients list for a specific recipe."""
    if engine is None:
        return jsonify({"error": "Database not configured."}), 500

    try:
        with engine.connect() as conn:
            query = text("""
                SELECT i.name, i.category, ri.quantity, ri.unit
                FROM recipe_ingredients ri
                JOIN ingredients i ON ri.ingredient_id = i.ingredient_id
                WHERE ri.recipe_id = :rid
                ORDER BY i.category, i.name
            """)
            result = conn.execute(query, {"rid": recipe_id})

            ingredients = []
            for row in result:
                ingredients.append({
                    "name": row[0],
                    "category": row[1],
                    "quantity": row[2],
                    "unit": row[3],
                })

            conn.commit()
            return jsonify(ingredients)

    except Exception as e:
        print(f"Error fetching ingredients: {traceback.format_exc()}")
        return jsonify({"error": str(e)}), 500


@app.route("/api/stats", methods=["GET"])
def get_stats():
    """Dashboard stats for the home page."""
    if engine is None:
        return jsonify({"error": "Database not configured."}), 500

    try:
        with engine.connect() as conn:
            stats = {}

            r = conn.execute(text("SELECT COUNT(*) FROM recipes"))
            stats["total_recipes"] = r.scalar()

            r = conn.execute(text("SELECT COUNT(*) FROM ingredients"))
            stats["total_ingredients"] = r.scalar()

            r = conn.execute(text("SELECT COUNT(DISTINCT cuisine) FROM recipes"))
            stats["total_cuisines"] = r.scalar()

            r = conn.execute(text("""
                SELECT cuisine, COUNT(*) as cnt
                FROM recipes GROUP BY cuisine ORDER BY cnt DESC
            """))
            stats["cuisines"] = [{"name": row[0], "count": row[1]} for row in r]

            r = conn.execute(text("""
                SELECT diet_type, COUNT(*) as cnt
                FROM recipes GROUP BY diet_type ORDER BY cnt DESC
            """))
            stats["diets"] = [{"name": row[0], "count": row[1]} for row in r]

            conn.commit()
            return jsonify(stats)

    except Exception as e:
        print(f"Error fetching stats: {traceback.format_exc()}")
        return jsonify({"error": str(e)}), 500


if __name__ == "__main__":
    port = int(os.environ.get("PORT", 8080))
    app.run(host="0.0.0.0", port=port, threaded=True)
