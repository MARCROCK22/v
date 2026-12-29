fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { show(1) }
$for method in Command.methods { Command{}.$method() }
