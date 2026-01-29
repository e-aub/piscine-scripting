import json

def merge_two(dic):
    while True:
        print("Add a new entry:")
        key=input("key: ")
        if key.lower() == "exit":
            break
        value=int(input("Value: "))
        dic[key] = value
    return json.dumps(dic)
