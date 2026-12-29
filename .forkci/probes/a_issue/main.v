fn show[T](value T) {
	println("show ${value}")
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
