import json
def get_recipes(file_name: str):
    with open(file_name, "r") as file:
        data = file.read()
        return json.loads(data)

    
# print(get_recipes("recipes_data.json"))