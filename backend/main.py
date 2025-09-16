
from flask import Flask, request, jsonify
import requests

app = Flask(__name__)

# IMPORTANT: Replace with your actual Spoonacular API key
API_KEY = '51b113be35af43e8b25afd4d3dd8dcba'
API_URL = 'https://api.spoonacular.com/recipes/findByIngredients'

@app.route('/get_recipes', methods=['POST'])
def get_recipes():
    data = request.get_json()
    if not data or 'ingredients' not in data:
        return jsonify({"error": "Missing ingredients"}), 400

    ingredients = data.get('ingredients', '')

    params = {
        'ingredients': ingredients,
        'apiKey': API_KEY,
        'number': 10,  # Number of recipes to return
        'ranking': 1,  # Prioritize recipes that use more of the provided ingredients
        'ignorePantry': True,
    }

    try:
        response = requests.get(API_URL, params=params)
        response.raise_for_status()  # Raise an exception for bad status codes

        recipes_data = response.json()

        if not recipes_data:
            return jsonify({"recipes": []})

        # Format the response to match the frontend's expectation
        formatted_recipes = [
            {
                "title": recipe.get('title', 'No Title'),
                "image": recipe.get('image', ''),
                "description": f"{recipe.get('usedIngredientCount', 0)} of your ingredients used."
            }
            for recipe in recipes_data
        ]

        return jsonify({'recipes': formatted_recipes})

    except requests.exceptions.RequestException as e:
        return jsonify({"error": f"Unable to fetch recipes: {e}"}), 500

if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=True)
