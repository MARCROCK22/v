fn show[T](value T) string {
	return "show ${value}"
}
struct Command {}
fn (c Command) run() string { return show(1) }
fn (c Command) run2() string { return show("s") }

enum Color { a b }
fn (e Color) name() string { return show(int(e)) }
fn main() { $for v in Color.values { println(v.value.name()) } }
