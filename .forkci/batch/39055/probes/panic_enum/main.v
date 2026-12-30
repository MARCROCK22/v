fn same[T](value T) T {
	return value
}
enum Color {
	red
}

fn (c Color) str() string {
	return same('a red one')
}

fn main() {
	panic(Color.red)
}
