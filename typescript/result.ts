// 判別共用体による Result 型
type Result<T, E> = { ok: true; value: T } | { ok: false; error: E };

const ok = <T>(value: T): Result<T, never> => ({ ok: true, value });
const err = <E>(error: E): Result<never, E> => ({ ok: false, error });

function map<T, U, E>(r: Result<T, E>, f: (v: T) => U): Result<U, E> {
  return r.ok ? ok(f(r.value)) : r;
}

function parseAge(input: string): Result<number, string> {
  const n = Number(input);
  if (!Number.isInteger(n)) return err(`整数ではありません: ${input}`);
  if (n < 0 || n > 150) return err(`範囲外です: ${n}`);
  return ok(n);
}

for (const s of ["42", "abc", "200"]) {
  const r = map(parseAge(s), (n) => `${n} 歳`);
  console.log(r.ok ? r.value : `エラー: ${r.error}`);
}
