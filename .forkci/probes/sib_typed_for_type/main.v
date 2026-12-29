fn show[T](value T) {
	println(value)
}

struct Command {}

fn (c Command) run() { show(1) }
fn main() { c := Command{} $for method in c.methods { c.$method() } }
