calendar = {
        "Monday" : 1,
        "Tuesday": 2,
        "Wednesday": 3,
        "Thursday": 4,
        "Friday" : 5,
        "Saturday": 6,
        "Sunday": 7,
        }
reverse_calendar = {v: k for k, v in calendar.items()}


def day_from_number(day):
    return reverse_calendar.get(day)
def day_to_number(day):
    return calendar.get(day)
