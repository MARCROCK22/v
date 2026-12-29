fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn fail() ?int { return none }
fn main() {
	x := fail() or {
		$for m in Command.methods { println(Command{}.$m()) }
		3
	}
	println(x)
}
