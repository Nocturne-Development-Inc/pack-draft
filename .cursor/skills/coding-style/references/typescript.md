# TypeScript and React (coding style)

## Naming

- Convention to write Zod schemas is suffixing them with `*Schema` e.g. `UserSchema`.
- Use camelCase for functions and variables.
- Name types, interfaces, classes, functions, and variables after what they represent, with no suffixes that explain what they are.
  - Example: a `type` that represents a "Facility" should be called `Facility`, not `FacilityType`.
  - A variable that holds a numeric volume could be called `volume`, not `volumeNumber`.
    - Unit suffixes may be permissible if they're important for clarifying a measurement, ex: `volumeM3`.

## Types

- Declare object shapes with `interface`
  - As the TypeScript handbook suggests,
  - Use `type` only for what an interface can't express: unions, tuples, function types, mapped and conditional types, and new names for primitives or other existing types.
  - An interface has no implicit index signature, so it can't be passed where `Record<string, unknown>` is expected. If a shape must be, declare it with `type` and say why in a comment.
- Build one shape on another with `interface ... extends`, not with `&`.
  - `extends` reports a property that conflicts with the base, where an intersection silently merges them and can produce `never`.
  - The compiler also checks interfaces faster than intersections.
- Two interfaces with the same name in one scope merge silently instead of reporting a duplicate, so never reuse an interface name.
- Prefer `const enum` over regular `enum` but always create the associated string literal union type for it.

### Strong typing

- Strongly type as much as possible. Code should say what it is without the reader hovering over it.
- Almost every function, arrow function and callback has an explicit return type.
  - Does not include callbacks for test hooks like `it`, `describe`, etc.
- Generic constructors and calls state their type arguments.
  - Examples: `new Set<Listener>()`, `new Map<string, Filter>()`, `useState<Company | undefined>()`, `createContext<ContextValue | null>(null)`.
  - Do not rely on the declared variable type or contextual typing to fill them in.
- A variable whose initial value doesn't show its type (`[]`, `{}`, `null`, `undefined`) is declared with an explicit type.
- Never type something `unknown` or `any` unless that is the honest type.
  - Don't give a generic parameter a default of `unknown` to avoid choosing one.
- Casts / `as` should be avoided.
  - If a cast is unavoidable, say why in an explicit comment.
- Parameter types are always written out, even for small callbacks.
  - Unless the callback is passed straight to a typed API that fixes them.
    - Example: `array.map((record) => ...)`
- Declare types at module level, never inside a function, hook, `describe` or `it`.
  - That includes the shape of a value you cast to (`as unknown as { ... }`): give it a named type first.
- Always export types, so code that uses them can name them.
  - Test files are the exception, because nothing imports them.

## React

- Use PascalCase for React component names, as is required by React's practices.
- Use functional components almost exclusively.
- Define props with an explicit `interface`, named after the component they belong to. Declare the component as using the property type.
  - Example: a component `Foo` should have an interface `FooProps` and be declared as `const Foo: FC<FooProps>`.

For component structure, effects, and composition, see the [React components](../../../rules/react-components.mdc) rule when editing `.tsx` / `.jsx` files.

## Documentation

Always write TSDoc or JSDoc comments for functions, classes, and exported entities, but make them explanatory: say something the name and signature don't, such as a non-obvious behaviour or why the entity exists. Never just restate the name.

## Control flow

- Write control flow so each step reads on its own line.
- A function or arrow function whose body takes more than one line has braces and an explicit `return`.
  - Only a body that fits on one line can be a bare expression, such as `(value: number): number => value * 2`.
- A condition that combines more than one expression with `&&` or `||` is written as `if` statements, one expression per `if`, usually as guard clauses that return early.
  - This applies to `if` conditions, ternaries, and boolean values that are returned or passed as callbacks.
  - A default with `??`, such as `count ?? 0`, is not a condition and is fine.

Bad:

```ts
const haveSameOptions = (first: Options, second: Options): boolean =>
  first.enableChangeListener === second.enableChangeListener &&
  first.useNewConnection === second.useNewConnection;
```

Good:

```ts
const haveSameOptions = (first: Options, second: Options): boolean => {
  if (first.enableChangeListener !== second.enableChangeListener) {
    return false;
  }
  return first.useNewConnection === second.useNewConnection;
};
```

## File focus

- A file always has one primary member or type. This represents the most important concept for the file.
- The file should be named after its primary member, preserving that member's casing.
- Members have a relationship when one of them references the other.
  - Example: a function that takes a parameter of a certain type has a relationship with that type.
  - Example: a function that calls another function has a relationship with that function.
  - Relationships are always bidirectional.
  - Coupling is a type of relationship.
- Relationship strength can be roughly derived from the relative number of relationships of a member.
  - Example: a function that is only ever called from another function has a very strong relationship with that function.
  - Example: a function that calls a dozen other functions has weak relationships with each of those functions.
- Ideally, everything in a file is related to the primary member.
  - The stronger the relationship, the higher likelihood that it should be included in the same file.

## File size

- TypeScript file sizes should be targeting about 50-100 lines of functional readable code, including comments.
  - With imports and spacing, a file should have fewer than 120 lines of code total.
  - Test files are especially sparse, so they may have up to 240 lines.
  - Smaller files are acceptable, but don't make small files just to have small files.
- Once a file gets to be too big, break it into smaller files.
  - Members with weaker relationships with the primary member should be split out early.
  - Larger and more complex non-primary members should be split out early.
  - If several members are equally unrelated and/or large and/or complex, split them all out at the same time.