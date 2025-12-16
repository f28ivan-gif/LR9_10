import random
def a(tu, ru):
    return [[random.randint(-10, 10) for _ in range(ru)] for _ in range(tu)]
def b(c):
    f = []
    for d in c:
        found = 0
        for n in d:
            if abs(n) > 4:
                found = n
                break
        f.append(found)
    return f
c = a(6, 8)
e = b(c)
print("Двумерный массив 6x8:")
for d in c:
    print(d)
print("Одномерный массив:")
print(e)
