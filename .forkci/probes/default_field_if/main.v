fn show[T](value T) string {
	return "show ${value}"
}
struct Command {}
fn (c Command) run() string { return show(1) }
fn (c Command) run2() string { return show("s") }

struct Hold { cb fn () string = fn () string { $if true { return show(4) } $else { return '' } } }
fn main() { println(Hold{}.cb()) }
