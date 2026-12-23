from dataclasses import dataclass, field
from statistics import mean


@dataclass
class Student:
    name: str
    scores: list[int] = field(default_factory=list)

    @property
    def avg(self) -> float:
        return mean(self.scores)


students = [Student("Aiko", [90, 85, 92]), Student("Ben", [70, 65, 80]), Student("Chie", [88, 95, 91])]
for s in sorted(students, key=lambda s: s.avg, reverse=True):
    print(f"{s.name:<6} {s.avg:5.1f} {'★' * int(s.avg // 20)}")
