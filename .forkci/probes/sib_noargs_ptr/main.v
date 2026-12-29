fn show[T](value T) { println(value) }
struct Command { mut: n int }
fn (mut c Command) run() { c.n++ show(c.n) }
fn main() { mut c := &Command{} $for method in Command.methods { c.$method() } }
