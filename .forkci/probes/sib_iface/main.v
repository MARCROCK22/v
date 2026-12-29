fn show[T](value T) {
	println(value)
}

struct Command {}

interface Runner { run() }
fn (c Command) run() { show(1) }
fn main() { r := Runner(Command{}) _ = r $for method in Command.methods { Command{}.$method() } }
