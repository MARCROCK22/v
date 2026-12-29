fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn main() {
	name := 'run'
	println(Command{}.$name())
}
