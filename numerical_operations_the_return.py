def modulo(a: int|float, b: int|float) -> float:
    if b == 0:
        return 0
    else:
        return a % b
    
    
def divide(a: int|float, b: int|float) -> float:
    if b == 0:
        return 0
    else:
        return a / b

def integer_division(a: int, b: int) -> int:
    if b == 0:
        return 0
    else:
        return int(a / b)


