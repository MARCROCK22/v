fn show[T](v T) { println(v) }
struct Command {}
fn (c Command) run() { show('s') }
fn main() { show(1) }
