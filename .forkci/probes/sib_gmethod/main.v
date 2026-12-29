struct Command {}
fn (c Command) show[T](v T) { println(v) }
fn (c Command) run() { c.show(1) }
fn main() { $for method in Command.methods { $if method.name == 'run' { Command{}.$method() } } }
