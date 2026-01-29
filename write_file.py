import datetime as dt

def to_do(tasks: list[tuple[dt.date, str]]):
    with open("output.txt", "w") as f:
        for date_obj, task in tasks:
            formatted_date = date_obj.strftime("%A %d %B %Y")
            f.write(f"{formatted_date}: {task}\n")

