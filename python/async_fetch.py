import asyncio
import random


async def fetch(name: str) -> str:
    delay = random.uniform(0.1, 0.5)
    await asyncio.sleep(delay)
    return f"{name}: {delay:.2f}s"


async def main() -> None:
    results = await asyncio.gather(*(fetch(f"task-{i}") for i in range(5)))
    print("\n".join(results))


asyncio.run(main())
