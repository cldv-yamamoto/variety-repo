"""エラトステネスの篩 + 素数の可視化"""
from dataclasses import dataclass
from typing import Iterator


@dataclass(frozen=True)
class SieveResult:
    limit: int
    primes: list[int]

    @property
    def density(self) -> float:
        return len(self.primes) / self.limit


def sieve(limit: int) -> SieveResult:
    flags = bytearray([1]) * (limit + 1)
    flags[0:2] = b"\x00\x00"
    for i in range(2, int(limit**0.5) + 1):
        if flags[i]:
            flags[i * i :: i] = bytearray(len(flags[i * i :: i]))
    return SieveResult(limit, [i for i, f in enumerate(flags) if f])


def twin_primes(primes: list[int]) -> Iterator[tuple[int, int]]:
    return ((a, b) for a, b in zip(primes, primes[1:]) if b - a == 2)


if __name__ == "__main__":
    r = sieve(100)
    print(f"{r.limit} 以下の素数: {len(r.primes)} 個 (密度 {r.density:.0%})")
    print(r.primes)
    print("双子素数:", list(twin_primes(r.primes)))
