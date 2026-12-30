enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

fn main() {
	c := Color.blue
	println([1, 2].map(c.tag[int]))
}
