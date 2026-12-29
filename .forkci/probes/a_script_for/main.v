fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

for _ in 0 .. 1 {
	$for method in Command.methods {
		Command{}.$method()
	}
}
