fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

struct Holder {
	n int = fn () int {
		$for method in Command.methods {
			Command{}.$method()
		}
		return 3
	}()
}

fn main() {
	println(Holder{}.n)
}
