fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { n := 4 f := fn [n] () { show(n) } f() }
fn main() { $for method in Command.methods { Command{}.$method() } }
