export function binarySearch<T>(arr: readonly T[], target: T, cmp: (a: T, b: T) => number): number {
  let lo = 0;
  let hi = arr.length - 1;
  while (lo <= hi) {
    const mid = (lo + hi) >>> 1;
    const c = cmp(arr[mid], target);
    if (c === 0) return mid;
    if (c < 0) lo = mid + 1;
    else hi = mid - 1;
  }
  return -1;
}

const nums = [1, 3, 5, 7, 9, 11];
console.log(binarySearch(nums, 7, (a, b) => a - b)); // 3
