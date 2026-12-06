import advent/cli.{die}
import advent/day01
import advent/day02
import advent/day03
import advent/fetch
import advent/input
import argv
import gleam/int
import gleam/io
import gleam/result
import gleam/string

@external(erlang, "erlang", "halt")
fn halt(status: Int) -> Nil

const usage =
  "usage: advent <command>

commands:
  fetch [--session <cookie>] [--input-dir <dir>] <day> [year]
                       download input to <dir>/dayNN.txt
  solve [--part 1|2] [--input-dir <dir>] <day>
                       run the solver for <day> on <dir>/dayNN.txt

Run `advent <command> --help` for details."

const solve_usage =
  "usage: advent solve [--part 1|2] [--input-dir <dir>] <day>

Runs the solver for <day> on <dir>/dayNN.txt and prints the answer.
Get the input first with `advent fetch <day>`.

Options:
  --part 1|2           which part to solve (default: 1)
  --input-dir <dir>    where inputs live (default: ./inputs)
  -h, --help           show this help

Examples:
  advent solve 1
  advent solve 1 --part 2
  advent solve 1 --input-dir ~/aoc/inputs"

pub fn main() {
  case argv.load().arguments {
    ["fetch", ..args] -> fetch.run(args)
    ["solve", ..args] -> solve(args)
    ["help"] | ["-h"] | ["--help"] -> io.println(usage)
    _ -> die(usage)
  }
}

fn solve(args: List(String)) -> Nil {
  case cli.is_help(args) {
    True -> {
      io.println(solve_usage)
      cli.halt(0)
    }
    False -> Nil
  }
  let #(dir, args) = cli.flag(args, "input-dir")
  let dir = result.unwrap(dir, input.default_dir)
  let #(part, args) = cli.flag(args, "part")
  let part = case part {
    Error(_) | Ok("1") -> 1
    Ok("2") -> 2
    Ok(p) -> die("--part must be 1 or 2, got: " <> p)
  }
  let day = case args {
    [day] -> day
    _ -> die(solve_usage)
  }
  let n = case int.parse(day) {
    Ok(n) -> n
    Error(_) -> die("day must be a number, got: " <> day)
  }
  let solver = case n, part {
    1, 1 -> day01.part1
    1, 2 -> day01.part2
    2, 1 -> day02.part1
    2, 2 -> day02.part2
    3, 1 -> day03.part1
    3, 2 -> day03.part2
    _, _ -> die("no solver for day " <> day <> " part " <> int.to_string(part))
  }
  case input.load(dir, n) {
    Ok(text) -> solver(text) |> io.println
    Error(e) ->
      die(
        "can't read "
        <> input.path(dir, n)
        <> ": "
        <> string.inspect(e)
        <> " (run `advent fetch "
        <> day
        <> "` first)",
      )
  }
  halt(0)
}
