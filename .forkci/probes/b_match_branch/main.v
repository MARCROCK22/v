fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn main() {
	x := 1
	match x {
		1 { $for m in Command.methods { println(Command{}.$m()) } }
		else {}
	}
	if x == 1 { for { $for m in Command.methods { println(Command{}.$m()) } break } }
}
