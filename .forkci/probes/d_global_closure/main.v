@[has_globals]
module main
fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}
fn (c Command) run() string { return show(1) }
__global cb = fn () string {
	mut r := ''
	$for m in Command.methods { r += Command{}.$m() }
	return r
}
fn main() {
	println(cb())
}
