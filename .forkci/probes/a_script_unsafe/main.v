fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

unsafe {
	$for method in Command.methods {
		Command{}.$method()
	}
}
