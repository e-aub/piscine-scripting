def clean_list(list):
    if not list:
        return list

    if 'milk' not in list:
        list.append('milk')

    for i in range(len(list)):
        list[i]= f"{i+1}/ {list[i].strip().capitalize()}"

    return list
