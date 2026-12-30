enum Color {
	red
	blue
}

fn (c Color) pair[T, U](x T, y U) string {
	return '${c}:${x}:${y}'
}

fn main() {
	c := Color.blue
	f := c.pair[int, string]
	println(f(5, 'y'))
}
