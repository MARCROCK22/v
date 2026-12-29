fn show[T](value T) string {
	return "show ${value}"
}

struct Command {}

fn (c Command) run() string {
	return show(1)
}

fn each[T](x T) { $for m in T.methods { println(x.$m()) } }
fn main() { each(Command{}) }
