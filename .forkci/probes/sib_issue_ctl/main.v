fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() {
	show(1)
}

fn main() {
	Command{}.run()
	$for method in Command.methods {
		Command{}.$method()
	}
}
