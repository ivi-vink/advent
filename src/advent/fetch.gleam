//// Download an Advent of Code input to <input-dir>/dayNN.txt.
//// See `usage` below, or run `advent fetch --help`.

import advent/cli.{die}
import advent/input
import envoy
import gleam/http/request
import gleam/httpc
import gleam/int
import gleam/io
import gleam/result
import gleam/string
import simplifile

const usage =
  "usage: advent fetch [--session <cookie>] [--input-dir <dir>] <day> [year]

Downloads the puzzle input for <day> (year defaults to 2026) to
<dir>/dayNN.txt, overwriting it if present.

Options:
  --session <cookie>   adventofcode.com session cookie (default: $AOC_SESSION)
  --input-dir <dir>    where to save inputs (default: ./inputs)
  -h, --help           show this help

Session cookie:
  Inputs are per-user, so fetching needs your adventofcode.com login cookie.
  1. Log in at https://adventofcode.com in your browser.
  2. Open dev tools (F12) -> Application/Storage -> Cookies ->
     https://adventofcode.com, and copy the value of the `session` cookie.
  3. Either pass it with --session <cookie>, or (preferred, keeps it out of
     shell history) export it:
       export AOC_SESSION=<cookie>
  --session takes precedence over AOC_SESSION. The cookie lasts about a
  month; if fetching fails with HTTP 400/500, grab a fresh one.

Examples:
  advent fetch 1
  advent fetch 5 2025 --session=<cookie>
  advent fetch 1 --input-dir ~/aoc/inputs"

pub fn run(args: List(String)) {
  case cli.is_help(args) {
    True -> {
      io.println(usage)
      cli.halt(0)
    }
    False -> Nil
  }
  let #(session, args) = cli.flag(args, "session")
  let #(dir, args) = cli.flag(args, "input-dir")
  let dir = result.unwrap(dir, input.default_dir)
  let #(day, year) = case args {
    [day] -> #(day, "2026")
    [day, year] -> #(day, year)
    _ -> die(usage)
  }
  let assert Ok(n) = int.parse(day) as "day must be a number"
  let session = case
    result.lazy_or(session, fn() { envoy.get("AOC_SESSION") })
  {
    Ok(s) -> s
    Error(_) ->
      die(
        "no session cookie: pass --session or set AOC_SESSION (see advent fetch --help)",
      )
  }

  let url = "https://adventofcode.com/" <> year <> "/day/" <> day <> "/input"
  let assert Ok(req) = request.to(url)
  let req =
    req
    |> request.set_header("cookie", "session=" <> session)
    // AoC asks automated tools to identify themselves.
    |> request.set_header("user-agent", "gleam advent/fetch")

  let body = case httpc.send(req) {
    Ok(resp) if resp.status == 200 -> resp.body
    Ok(resp) -> die("HTTP " <> int.to_string(resp.status) <> ": " <> resp.body)
    Error(e) -> die("request failed: " <> string.inspect(e))
  }

  let path = input.path(dir, n)
  let assert Ok(_) = simplifile.create_directory_all(dir)
  let assert Ok(_) = simplifile.write(path, body)
  io.println("wrote " <> path)
}
