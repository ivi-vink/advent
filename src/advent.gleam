import gleam/io
import gleam/string
import gleam/order
import gleam/option
import gleam/dict
import gleam/list

@external(erlang, "erlang", "halt")
fn halt(status: Int) -> Nil

const in = [
57,
57,
55,
57,
76,
78,
57,
45,
43,
78,
43,
76,
43,
78,
57,
45,
57,
76,
43,
43,
76
]

pub fn main() {
  in
  |> list.fold(dict.new(), fn(acc, record) {
    acc
    |> dict.upsert(record, fn(maybe) {
      case maybe {
        option.Some(r) -> r +1
        option.None -> 1
      }
    })
  })
  |> dict.to_list()
  |> list.sort(fn(a, b) {
    let #(_, na) = a
    let #(_, nb) = b
    case na > nb {
      True -> order.Lt
      False -> order.Gt
    }
  })
  |> list.take(3)
  |> list.fold(1, fn(total, pair) {
    let #(record, _) = pair
    total * record
  })
  |> string.inspect
  |> io.println()
  halt(0)
}
