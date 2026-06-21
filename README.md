# lua-crnlib

A small Rust std-like library for my personal Lua projects.
Provides an `Option` type, lazy iterators, and some type helpers to minimize the time I'm directly messing with setmetatable.

## Modules

- **option** — Rust-style `Option<T>` with `some`/`none`, `map`, `unwrap`, etc.
- **iter** — chainable lazy iterators: `map`, `filter`, `enumerate`, `skip`, `chain`, etc
- **table** — basic type/instance utilities that wrap setmetatable

## Usage

```lua
local Option = require("crnlib.option")
local Iter = require("crnlib.iter")

local val = Option.some(42)
  :map(function(x) return x * 2 end)
  :unwrap_or(0)

local iterator = Iter.array({10, 20, 30}):enumerate():skip(1):map(function(val) return val[1] + val[2] end) 

for val in iterator:clone():it() do
  local i, v = val
  print(i, v)
end

local as_array = iterator:collect()
```

## Tests

Some basic tests can be run with the `./test.sh` script
