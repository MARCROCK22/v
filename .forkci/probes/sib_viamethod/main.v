fn show[T](value T) {
	println(value)
}

struct Command {}

struct Other {}
fn (o Other) go() { show(7) }
fn (c Command) run() { o := Other{} o.go() }
fn main() { $for method in Command.methods { Command{}.$method() } }
