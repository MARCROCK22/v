fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn (c Command) take(a int, b string) {}
fn main() {
	$for m in Command.methods {
		$for p in m.params { println(show(p.name)) }
	}
}
