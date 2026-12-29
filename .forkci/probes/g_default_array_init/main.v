fn show[T](value T) string {
	return "show ${value}"
}
struct Command {}
fn (c Command) run() string { return show(1) }
fn (c Command) run2() string { return show("s") }

struct Hold { xs []string = []string{len: 2, init: fn () string { mut r := '' $for m in Command.methods { r += Command{}.$m() } return r }()} }
fn main() { println(Hold{}.xs) }
