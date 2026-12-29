fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

fn work() {
	$for method in Command.methods {
		Command{}.$method()
	}
}
const table = [work]
fn main() {
	for f in table { f() }
}
