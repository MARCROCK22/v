fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

@[params]
struct Opt { text string = fn () string {
	mut r := ''
	$for m in Command.methods { r += Command{}.$m() }
	return r
}() }
fn go_on(o Opt) { println(o.text) }
fn main() { go_on() }
