fn show[T](value T) string {
	return "show ${value}"
}
struct Command {}
fn (c Command) run() string { return show(1) }
fn (c Command) run2() string { return show("s") }

struct Hold { cb fn () string = fn () string { mut r := '' $for m in Command.methods { r += Command{}.$m() } return r } }
fn main() { println(show(true)) println(Hold{}.cb()) }
