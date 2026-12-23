use std::collections::HashMap;

struct Memo {
    cache: HashMap<u64, u128>,
}

impl Memo {
    fn new() -> Self {
        Self { cache: HashMap::new() }
    }

    fn fib(&mut self, n: u64) -> u128 {
        if n < 2 {
            return n as u128;
        }
        if let Some(&v) = self.cache.get(&n) {
            return v;
        }
        let v = self.fib(n - 1) + self.fib(n - 2);
        self.cache.insert(n, v);
        v
    }
}

fn main() {
    let mut m = Memo::new();
    for n in [10, 50, 100, 150] {
        println!("fib({n}) = {}", m.fib(n));
    }
}
