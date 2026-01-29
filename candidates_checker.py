if __name__ == "__main__":
    import sys
    args = sys.argv
    if len(args) < 2:
        print("Error: wrong number of arguments")
        exit(1)

    num_of_candidates = args[1]

    try:
        number = int(num_of_candidates)
    except ValueError:
        print("Error: wrong number of arguments")
        exit(1)

    result = {}
    while number > 0:
        print("Add a new candidate:")
        name = input("name: ")
        try:
            age = int(input("age: "))
        except ValueError:
            print("Age must be an integer")
            continue

        result[name] = age
        number -= 1

    for k, v in result.items():
        if v < 18:
            print(f"{k} is not eligible (underaged)")
            continue
        if v > 60:
            print(f"{k} is not eligible (over the legal age)")
            continue
        print(f"{k} is eligible")

