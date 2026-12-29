struct Out {}
fn (c Out) show[T](v T) { println(v) }
struct Command { o Out }
fn (c Command) run() { c.o.show(1) }
fn main() { $for method in Command.methods { Command{}.$method() } }
