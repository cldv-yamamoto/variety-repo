<?php
final class Collection {
    public function __construct(private array $items) {}

    public function map(callable $f): static { return new static(array_map($f, $this->items)); }
    public function filter(callable $f): static { return new static(array_values(array_filter($this->items, $f))); }
    public function sum(): int|float { return array_sum($this->items); }
    public function toArray(): array { return $this->items; }
}

$result = (new Collection(range(1, 10)))
    ->filter(fn($n) => $n % 2 === 0)
    ->map(fn($n) => $n ** 2);

echo implode(', ', $result->toArray()), " / 合計 ", $result->sum(), PHP_EOL;
