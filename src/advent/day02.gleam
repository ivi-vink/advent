import gleam/option
import gleam/dict
import gleam/int
import gleam/list
import gleam/string

type Waypoint {
  Red
  Orange
  Yellow
  Green
  Blue
  Violet
}

fn waypoint(char: String) -> Waypoint {
  case char {
    "r" -> Red
    "o" -> Orange
    "y" -> Yellow
    "g" -> Green
    "b" -> Blue
    "v" -> Violet
    _ -> panic as { "unexpected waypoint: " <> string.inspect(char) }
  }
}

fn index(w: Waypoint) -> Int {
  case w {
    Red -> 0
    Orange -> 1
    Yellow -> 2
    Green -> 3
    Blue -> 4
    Violet -> 5
  }
}

fn distance(from: Waypoint, to: Waypoint) -> Int {
  let diff = index(to) - index(from)
  case int.modulo(diff, 6) {
    Ok(0) | Error(_) -> 6
    Ok(d) -> d
  }
}

fn waypoints(input: String) {
  string.to_graphemes(input)
  |> list.filter(fn(c) { !string.is_empty(string.trim(c)) })
  |> list.map(waypoint)
}

/// Total distance travelled, starting at a red waypoint.
fn execute(l: List(Waypoint)) -> String {
  let #(_, total) =
    list.fold(l, #(Red, 0), fn(acc, w) {
      let #(current, d) = acc
      #(w, d + distance(current, w))
    })
  int.to_string(total)
}

pub fn part1(input: String) -> String {
  waypoints(input)
  |> execute
}


const colors = [Red, Orange, Yellow, Green, Blue, Violet]

fn longest_program(l: List(Waypoint)) {
  let buckets = l
  |> list.fold(dict.new(), fn(acc, w) {
    dict.upsert(acc, w, fn(maybe) {
      case maybe {
        option.Some(bucket) -> list.append(bucket, [w])
        option.None -> [w]
      }
    })
  })

  let longest_next = case colors {
    [] -> panic as "impossible"
    [red, ..others] -> {
      list.append([red], list.reverse(others))
    }
  }

  longest_next
  |> list.map(fn(w) {
    case dict.get(buckets, w) {
      Ok(bucket) -> bucket
      Error(_) -> []
    }
  })
  |> list.flatten
}

pub fn part2(input: String) -> String {
  waypoints(input)
  // |> list.sort(fn(a,b) {int.compare(index(a), index(b))})
  |> longest_program
  |> execute
}
