fn show[T](value T) string {
	return "show ${value}"
}
struct Command {}
fn (c Command) run() string { return show(1) }
fn (c Command) run2() string { return show("s") }

struct R { s string }
fn (r &R) free() { println(show(5)) }
fn main() { r := R{'x'} println(r.s) }
