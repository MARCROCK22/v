struct Command {}
fn (c Command) run() { mut m := map[string]int{} m['a'] = 1 mut a := [3,1,2] a.sort() println(m) println(a.map(it * 2)) println('${1.5:.2f}') }
fn main() { $for method in Command.methods { Command{}.$method() } }
