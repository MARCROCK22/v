fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn main() {
	a := [1].map(fn (i int) string {
		mut r := ''
		$for m in Command.methods { r += Command{}.$m() }
		return r
	})
	println(a)
}
