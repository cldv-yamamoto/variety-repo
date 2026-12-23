type Handler<T> = (payload: T) => void;

export class Emitter<Events extends Record<string, unknown>> {
  private handlers: { [K in keyof Events]?: Handler<Events[K]>[] } = {};

  on<K extends keyof Events>(event: K, h: Handler<Events[K]>): () => void {
    (this.handlers[event] ??= []).push(h);
    return () => {
      this.handlers[event] = this.handlers[event]?.filter((x) => x !== h);
    };
  }

  emit<K extends keyof Events>(event: K, payload: Events[K]): void {
    this.handlers[event]?.forEach((h) => h(payload));
  }
}

const bus = new Emitter<{ login: { user: string }; logout: void }>();
const off = bus.on("login", ({ user }) => console.log(`${user} がログイン`));
bus.emit("login", { user: "riko" });
off();
