fn show[T](value T) {
	println("show ${value}")
}

struct Command {}

fn (c Command) run() {
	show(1)
}

struct S {}
fn (s S) str() string {
	$for method in Command.methods {
		Command{}.$method()
	}
	return 'S!'
}
fn main() {
	println('${[S{}]}')
}
