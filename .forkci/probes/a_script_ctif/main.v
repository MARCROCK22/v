fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

$if !foo ? {
	$for method in Command.methods {
		Command{}.$method()
	}
}
