fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

const n = fn () int {
	$for method in Command.methods {
		Command{}.$method()
	}
	return 3
}()

fn main() {
	println(n)
}
