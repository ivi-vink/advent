import gleam/set
import gleam/result
import gleam/bool
import gleam/io
import gleam/pair
import gleam/option
import gleam/dict
import gleam/int
import gleam/list
import gleam/string

type Tree {
  Tree(x: Int, y: Int)
}

type Side {
  Side(left: Tree, right: Tree)
}

fn ends(side: Side) {
  #(side.left.y, side.right.y)
}

fn length(side: Side) {
  side.right.y - side.left.y
}

type Square {
  Square(top: Side, bot: Side)
}

fn trees(input: String) {
  input
  |> string.split("\n")
  |> list.map(string.to_graphemes)
  |> list.index_map(fn(line, n) {
    line
    |> list.index_map(fn(char, k) {#(char, k)})
    |> list.filter_map(fn(pair) {
      case pair {
        #("#", k) -> Ok(Tree(x: n, y: k))
        _ -> Error("not a tree")
      }
    })
  })
}

fn sides_line(line: List(Tree)) {
  case line {
    [] -> []
    [left, ..rest] -> list.append(
      rest |> list.map(fn(right) {Side(left, right)}),
      sides_line(rest)
    )
  }
}

fn sides(trees: List(List(Tree))) {
  trees
  |> list.fold([], fn(acc, line: List(Tree)) {
    acc |> list.append(sides_line(line))
  })
}

fn is_square(top: Side, bot: Side) {
  length(top) == bot.left.x - top.left.x
}

fn squares(sides: List(Side)) {
  squares_loop(sides, dict.new())
}

fn squares_loop(sides: List(Side), aligned: dict.Dict(#(Int, Int), List(Side))) {
  case sides {
    [] -> []
    [side, ..rest] -> {
      let #(squares, missed) =
        aligned
        |> dict.get(ends(side))
        |> result.unwrap([])
        |> list.partition(fn(top) {is_square(top, side)})

      squares
      |> list.map(fn(s) {Square(s, side)})
      |> list.append(squares_loop(rest, aligned |> dict.upsert(ends(side), fn(value) {
        case value {
          option.Some(_) -> [side, ..missed]
          option.None -> [side]
        }
      })))
    }
  }
}


pub fn part1(input: String) -> String {
  let all = trees(input)
  |> sides
  |> squares

  all
  |> list.length
  |> string.inspect
}

pub fn part2(input: String) -> String {
  let all =
    trees(input)
    |> list.flatten

  let allset = all |> set.from_list

  all
  |> list.combination_pairs
  |> list.filter_map(fn(side) {
    let #(a, b) = side
    let dx = b.x - a.x
    let dy = b.y - a.y

    let c = Tree(b.x - dy, b.y + dx)
    let d = Tree(a.x - dy, a.y + dx)
    case set.contains(allset, c) && set.contains(allset, d) {
      True -> Ok([a, b, c, d])
      False -> Error(Nil)
    }
  })
  |> list.length
  |> int.divide(2)
  |> result.unwrap(0)
  |> string.inspect
}
