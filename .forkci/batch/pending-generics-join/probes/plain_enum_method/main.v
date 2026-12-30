enum Color {
	red
	blue
}

fn (c Color) tag(x int) string {
	return '${c}:${x}'
}

fn main() {
	c := Color.blue
	f := c.tag
	println(f(5))
}
