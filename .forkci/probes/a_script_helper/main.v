fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

fn helper() { println('helper') }
$for method in Command.methods {
	helper()
	Command{}.$method()
}
