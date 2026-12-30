fn show[T](value T) string {
	return 'show ${value}'
}

struct V {
	n int
}

enum Color {
	red
}

fn (c Color) str() string {
	return show(int(c))
}

fn main() {
	println([Color.red])
}
