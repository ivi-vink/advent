import advent/day01
import advent/day02
import advent/day03
import gleeunit

pub fn main() {
  gleeunit.main()
}

// 57 x6, 43 x5, 76 x4 -> 57 * 43 * 76
pub fn day01_example_test() {
  let example =
    "57\n57\n55\n57\n76\n78\n57\n45\n43\n78\n43\n76\n43\n78\n57\n45\n57\n76\n43\n43\n76\n"
  assert day01.part1(example) == "186276"
}

pub fn day02_part1_examples_test() {
  assert day02.part1("obbvb") == "16"
  assert day02.part1("roygbv") == "11"
  assert day02.part1("vbgyor") == "30"
  assert day02.part1("vvvvvv") == "35"
}

pub fn day02_part2_examples_test() {
  assert day02.part2("rybryb") == "32"
  assert day02.part2("vrvbvg") == "33"
  assert day02.part2("groovyyoyo") == "55"
  assert day02.part2("roygbvroygbvroygbv") == "103"
}

pub fn day03_part1_examples_test() {
  // one square each
  assert day03.part1("#...#\n.....\n.....\n.....\n#...#\n") == "1"
  assert day03.part1(".#..#\n.....\n.....\n.#..#\n.....\n") == "1"
  assert day03.part1(".....\n.....\n.##..\n.##..\n.....\n") == "1"
  assert day03.part1("#.###\n.##.#\n##.##\n.#.#.\n.##.#\n") == "1"
  // two squares each
  assert day03.part1("#..#\n.##.\n.##.\n#..#\n") == "2"
  assert day03.part1("#...#\n.....\n..#.#\n.....\n#.#.#\n") == "2"
  assert day03.part1(
      "#...#..\n.......\n..#...#\n.......\n#...#..\n.......\n..#...#\n",
    )
    == "2"
  assert day03.part1(".##..\n.##.#\n.....\n#.##.\n..##.\n") == "2"
  assert day03.part1("#.#.#\n.....\n#.#.#\n.....\n#.#.#\n") == "5"
  assert day03.part1("#####\n#####\n#####\n#####\n#####\n") == "30"
}

pub fn day03_part2_examples_test() {
  // one square each
  assert day03.part2("#...#\n.....\n.....\n.....\n#...#\n") == "1"
  assert day03.part2(".#...\n....#\n.....\n#....\n...#.\n") == "1"
  assert day03.part2("..#..\n.....\n#...#\n.....\n..#..\n") == "1"
  assert day03.part2(
      "....#..\n.......\n#......\n.......\n......#\n.......\n..#....\n",
    )
    == "1"
  // six squares each
  assert day03.part2(
      "#..#..#\n.......\n.......\n#..#..#\n.......\n.......\n#..#..#\n",
    )
    == "6"
  assert day03.part2(
      "..#....\n....#..\n.#....#\n...#...\n#....#.\n..#....\n....#..\n",
    )
    == "6"
  assert day03.part2("#.###\n.##.#\n##.##\n.#.#.\n.##.#\n") == "5"
  assert day03.part2(
      "#######\n#######\n#######\n#######\n#######\n#######\n#######\n",
    )
    == "196"
}
