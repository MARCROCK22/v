fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { show(1) }
fn call(f fn ()) { f() }
fn main() { c := Command{} $for method in Command.methods { call(c.$method) } }
