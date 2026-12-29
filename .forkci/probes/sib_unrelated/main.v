fn show[T](value T) {
	println(value)
}

struct Command {}

fn other[T](v T) T { return v }
fn (c Command) run() { show(1) }
fn main() {
	println(other(5))
	$for method in Command.methods { Command{}.$method() }
}
