enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

fn main() {
	c := Color.blue
	f := c.tag[int, string]
	println(f(5))
}
