// 小さなイベント駆動 Todo ストア
class Store extends EventTarget {
  #items = new Map();
  #nextId = 1;

  add(title) {
    const item = { id: this.#nextId++, title, done: false };
    this.#items.set(item.id, item);
    this.dispatchEvent(new CustomEvent("change", { detail: item }));
    return item;
  }

  toggle(id) {
    const item = this.#items.get(id);
    if (item) item.done = !item.done;
    this.dispatchEvent(new CustomEvent("change", { detail: item }));
  }

  get summary() {
    const all = [...this.#items.values()];
    return `${all.filter((i) => i.done).length}/${all.length} 完了`;
  }
}

const store = new Store();
store.addEventListener("change", (e) => console.log("更新:", e.detail));
const a = store.add("デモを準備する");
store.add("コーヒーを淹れる");
store.toggle(a.id);
console.log(store.summary);
