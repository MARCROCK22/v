fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() {
	show(1)
}

fn main() {
	$for method in Command.methods {
		Command{}.$method()
	}
}
