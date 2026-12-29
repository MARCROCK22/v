struct Command {}
fn (c Command) run() { mut a := [3, 1] a.sort() println(a) }
$for m in Command.methods { Command{}.$m() }
