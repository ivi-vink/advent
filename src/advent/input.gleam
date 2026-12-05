//// Puzzle inputs live in <dir>/dayNN.txt; dir defaults to ./inputs.

import gleam/int
import gleam/string
import simplifile

pub const default_dir = "inputs"

pub fn path(dir: String, day: Int) -> String {
  dir <> "/day" <> string.pad_start(int.to_string(day), 2, "0") <> ".txt"
}

pub fn load(dir: String, day: Int) -> Result(String, simplifile.FileError) {
  simplifile.read(path(dir, day))
}
