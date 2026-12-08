# Python scratch file — mess around freely, LSP is active


def greet(name: str) -> str:
    return f"hello, {name}"


def add(a: int, b: int) -> int:
    return a + b


items = ["one", "two", "three"]

for i, item in enumerate(items):
    print(i, item)

print(greet("world"))
print(add(1, 2))
