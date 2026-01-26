def clean_list(list):
    if not list:
        return list

    if not any(item.strip().lower() == 'milk' for item in list):
        list.append('milk')

    for i in range(len(list)):
        list[i]= f"{i+1}/ {list[i].strip().capitalize()}"

    return list
