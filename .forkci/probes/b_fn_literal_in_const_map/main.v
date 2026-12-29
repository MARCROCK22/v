fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

const table = {
	'a': fn () string {
		mut r := ''
		$for m in Command.methods { r += Command{}.$m() }
		return r
	}
}
fn main() { println(table['a'] or { return }()) }
