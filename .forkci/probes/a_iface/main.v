fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

interface Worker { work() }
struct W {}
fn (w W) work() {
	$for method in Command.methods {
		Command{}.$method()
	}
}
fn main() {
	ws := [Worker(W{})]
	for x in ws { x.work() }
}
