import json
import os

def credentials_search():
    log_file = "logs.json"
    output_file = "credentials.json"

    if not os.path.isfile(log_file):
        return 
    try:
        with open(log_file, "r") as f:
            data = json.load(f)
    except (FileNotFoundError, json.JSONDecodeError):
        return

    result = {}

    def search_keys(obj):
        if isinstance(obj, dict):
            for k, v in obj.items():
                if k in ("password", "secret"):
                    result[k] = v
                elif isinstance(v, dict):
                    search_keys(v)
                elif isinstance(v, list):
                    for item in v:
                        search_keys(item)
        elif isinstance(obj, list):
            for item in obj:
                search_keys(item)

    search_keys(data)

    if result:
        with open(output_file, "w") as f_out:
            json.dump(result, f_out, indent=2)
