fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

struct Holder {
	cb fn () = fn () {
		$for method in Command.methods {
			Command{}.$method()
		}
	}
}

fn main() {
	h := Holder{}
	h.cb()
}
