import gleam/dict
import gleam/io
import gleam/result
import gsv

pub fn main() -> Nil {
  trial_from_lists()
  reconversion_dicts()
}

fn trial_from_lists() -> Nil {
  // リストの先頭がヘッダー、2個目以降が要素になる
  let rows = [["hello", "world"], ["goodbye", "mars"]]
  io.println(gsv.from_lists(rows, separator: ",", line_ending: gsv.Unix))
}

// csvデータをDictに変換し、再度csvデータに変換して並び順が変わっていないことを検証する
fn reconversion_dicts() -> Nil {
  "animal, pet,name,cuteness
true,dog,Fido,100
true,cat,,1000
"
  |> gsv.to_dicts(separator: ",")
  |> result.unwrap([dict.new()])
  |> gsv.from_dicts(separator: ",", line_ending: gsv.Unix)
  |> io.println()
}
