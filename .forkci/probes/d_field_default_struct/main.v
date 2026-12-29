fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}
fn (c Command) run() string { return show(1) }
fn make() string {
	mut r := ''
	$for m in Command.methods { r += Command{}.$m() }
	return r
}
struct Holder { text string = make() }
struct Outer { h Holder }
fn main() {
	println(Outer{}.h.text)
}
