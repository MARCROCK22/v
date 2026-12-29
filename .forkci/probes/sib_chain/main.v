fn inner[T](v T) { println('inner ${v}') }
fn show[T](value T) {
	println(value)
}

struct Command {}

fn mid[T](v T) { inner(v) inner('s') show(v) }
fn (c Command) run() { mid(1) }
fn main() { $for method in Command.methods { Command{}.$method() } }
