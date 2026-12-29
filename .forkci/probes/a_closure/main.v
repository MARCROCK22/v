fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

fn main() {
	x := 4
	f := fn [x] () {
		$for method in Command.methods {
			println(x)
			Command{}.$method()
		}
	}
	f()
}
