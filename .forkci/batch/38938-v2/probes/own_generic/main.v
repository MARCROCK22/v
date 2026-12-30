const size = 4

enum Level {
	a = size
}

fn show[T](x T) string {
	return "${x} ${int(x)}"
}

fn main() {
	println(show(Level.a))
}
