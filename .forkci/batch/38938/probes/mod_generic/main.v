import m

enum Level {
	a = m.size
}

fn show[T](x T) string {
	return "${x} ${int(x)}"
}

fn main() {
	println(show(Level.a))
}
