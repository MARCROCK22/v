fn show[T](value T) string {
	return 'v${value}'
}

enum Color {
	red
}

fn (c Color) str() string {
	return show(int(c))
}

fn main() {
	dump(Color.red)
}
