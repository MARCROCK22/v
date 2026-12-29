fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

fn unused() {
	$for method in Command.methods {
		Command{}.$method()
	}
}
fn main() {
	a := [1, 2, 3]
	println(a.map(it * 2))
}
