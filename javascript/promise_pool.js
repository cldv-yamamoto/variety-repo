async function pool(tasks, limit = 3) {
  const results = [];
  let i = 0;
  const run = async () => {
    while (i < tasks.length) {
      const idx = i++;
      results[idx] = await tasks[idx]();
    }
  };
  await Promise.all(Array.from({ length: limit }, run));
  return results;
}

const sleep = (ms) => new Promise((r) => setTimeout(r, ms));
const tasks = [...Array(8)].map((_, n) => async () => {
  await sleep(100 * (n % 3));
  return n * 10;
});

pool(tasks).then(console.log);
