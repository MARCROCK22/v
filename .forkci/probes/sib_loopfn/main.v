fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { show(1) }
fn all() { $for method in Command.methods { Command{}.$method() } }
fn main() { all() }
