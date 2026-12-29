fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run(n int, s string) { show(n) show(s) }
fn main() { $for method in Command.methods { Command{}.$method(3, 'x') } }
