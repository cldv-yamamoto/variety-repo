from itertools import product

Cell = tuple[int, int]


def step(alive: set[Cell]) -> set[Cell]:
    counts: dict[Cell, int] = {}
    for x, y in alive:
        for dx, dy in product((-1, 0, 1), repeat=2):
            if dx or dy:
                counts[(x + dx, y + dy)] = counts.get((x + dx, y + dy), 0) + 1
    return {c for c, n in counts.items() if n == 3 or (n == 2 and c in alive)}


def show(alive: set[Cell], size: int = 8) -> None:
    for y in range(size):
        print("".join("■" if (x, y) in alive else "·" for x in range(size)))
    print()


glider = {(1, 0), (2, 1), (0, 2), (1, 2), (2, 2)}
for _ in range(4):
    show(glider)
    glider = step(glider)
