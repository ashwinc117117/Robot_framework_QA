def Decorater_Func(func):
    print("Entering Decorater Function")
    def inner(a, b):
        print("Inside Inner Function")
        return func(a, b)
    print("Go to Addition Function")
    return inner
@Decorater_Func
def Addition_Func(a, b):
    c = a+b
    print("Inside Addition Function")
    return c
print(Addition_Func(1, 2))
@Decorater_Func
def Subtraction_Func(f, e):
    d = f-e
    print("Inside Subtraction Function")
    return d
print(Subtraction_Func(6, 1))