fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { t := spawn show(5) t.wait() }
fn main() { $for method in Command.methods { Command{}.$method() } }
