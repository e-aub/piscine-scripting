import json

class User:
    username = "user"
    email = "something@mail.com"

def create_new_user(dic):
    if isinstance(dic, str):
        dic = json.loads(dic)
    user=User()
    if dic.get("username"):
        user.username = dic.get("username")
    if dic.get("email"):
        user.email = dic.get("email")
    return user
def user_to_json(user: User):
    return json.dumps(user.__dict__)
