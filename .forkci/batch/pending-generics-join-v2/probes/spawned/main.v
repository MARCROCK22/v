enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

fn main() {
	c := Color.blue
	f := c.tag[int]
	t := spawn f(5)
	println(t.wait())
}
