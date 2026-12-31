# oophaga-libs

Libraries for [Oophaga](https://github.com/Sliggoo92/Oophaga-Programming-Language).
Needs Oophaga 0.3.1 or newer, and `git`.

| Library | What it does |
|---|---|
| `json` | read, write and look through JSON |
| `cli` | command-line flags, options and help text |
| `vec` | 2D vectors and rectangles |
| `check` | small test suites |

## Use one

Run this in your project folder. The `//json` picks one library out of this repository.

    oophaga add https://github.com/Sliggoo92/oophaga-libs//json

Then import it with a name:

```
import "json" as json;
import "cli" as cli;
```

## json

```
var v: json.Value = json.parse("{\"hp\": 3}").value();
var hp: int64 = json.integer(json.get(v, "hp"), 0);
print(json.pretty(v));
```

`parse` returns `Result<json.Value, Error>`; the message has the line and column.
Build values with `json.Value.Object([...])`, `Array`, `Text`, `Integer`, `Number`, `Bool`, `Null`.
Read them with `get`, `at`, `length`, `text`, `integer`, `number`, `boolean`, or with `match`.

## cli

```
var p: cli.Parser = new cli.Parser("greet", "Says hello.");
p.flag("loud", "l", "shout");
p.option("name", "n", "friend", "who to greet");
var m: cli.Matches = p.parse(args()).value();
print(m.get("name"));
```

Accepts `--name value`, `--name=value`, `-n value`, and `--` to end options.
Short flags cannot be bundled (`-ab`). `help()` returns the help text.

## vec

`vec.V2` has `plus`, `minus`, `times`, `dot`, `length`, `distance`, `normalized`, `rotated`,
`angle` and `lerp`. `vec.Rect` has `center`, `contains` and `overlaps`.

## check

```
var t: check.Suite = new check.Suite("math");
t.equal("adds", 2 + 2, 4);
return t.done();      // 0 if all passed
```

## Working on these

Each folder has a `lib.ooph` and a `test.ooph`. Run all tests with `sh test.sh`.
