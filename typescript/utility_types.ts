interface User {
  id: number;
  name: string;
  email: string;
  role: "admin" | "member";
}

type PublicUser = Omit<User, "email">;
type UserPatch = Partial<Pick<User, "name" | "email">>;
type ReadonlyDeep<T> = { readonly [K in keyof T]: ReadonlyDeep<T[K]> };
type Getters<T> = { [K in keyof T as `get${Capitalize<string & K>}`]: () => T[K] };

const u: ReadonlyDeep<User> = { id: 1, name: "Riko", email: "r@example.com", role: "admin" };
const g: Getters<PublicUser> = {
  getId: () => u.id,
  getName: () => u.name,
  getRole: () => u.role,
};
const patch: UserPatch = { name: "Riko Y." };
console.log(g.getName(), patch);
