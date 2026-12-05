import gleam/dict
import gleam/int
import gleam/list
import gleam/option
import gleam/order
import gleam/string

fn n_fn(input: String, compare) {
  input
  |> string.split("\n")
  |> list.filter_map(fn(line) { int.parse(string.trim(line)) })
  |> list.fold(dict.new(), fn(acc, record) {
    acc
    |> dict.upsert(record, fn(maybe) {
      case maybe {
        option.Some(r) -> r + 1
        option.None -> 1
      }
    })
  })
  |> dict.to_list()
  |> list.sort(compare)
  |> list.take(3)
  |> list.fold(1, fn(total, pair) {
    let #(record, _) = pair
    total * record
  })
}

fn by_cdr(compare) {
  fn(a,b) {
    let #(_, na) = a
    let #(_, nb) = b
    compare(na, nb)
  }
}

/// Product of the three most frequent numbers (one number per line).
pub fn part1(input: String) -> String {
  n_fn(input, by_cdr(fn(a, b) {
    case a > b {
      True -> order.Lt
      False -> order.Gt
    }
  }))
  |> int.to_string
}

pub fn part2(input: String) -> String {
  n_fn(input, by_cdr(fn(a, b) {
    case a < b {
      True -> order.Lt
      False -> order.Gt
    }
  }))
  |> int.to_string
}
