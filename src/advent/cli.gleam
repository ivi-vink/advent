//// Tiny helpers shared by the subcommands.

import gleam/io
import gleam/list
import gleam/string

/// Pull `--name X` / `--name=X` out of args, anywhere in the list.
/// Returns the value (if given) and the remaining args.
pub fn flag(
  args: List(String),
  name: String,
) -> #(Result(String, Nil), List(String)) {
  take(args, "--" <> name, [])
}

fn take(args: List(String), flag: String, seen: List(String)) {
  let done = fn(value, tail) {
    #(Ok(value), list.append(list.reverse(seen), tail))
  }
  case args {
    [] -> #(Error(Nil), list.reverse(seen))
    [a] if a == flag -> die(flag <> " needs a value")
    [a, value, ..tail] if a == flag -> done(value, tail)
    [a, ..tail] ->
      case string.starts_with(a, flag <> "=") {
        True -> done(string.drop_start(a, string.length(flag) + 1), tail)
        False -> take(tail, flag, [a, ..seen])
      }
  }
}

pub fn is_help(args: List(String)) -> Bool {
  list.any(args, fn(a) { a == "-h" || a == "--help" || a == "help" })
}

pub fn die(msg: String) -> a {
  io.println_error(msg)
  halt(1)
  panic
}

@external(erlang, "erlang", "halt")
pub fn halt(status: Int) -> Nil
