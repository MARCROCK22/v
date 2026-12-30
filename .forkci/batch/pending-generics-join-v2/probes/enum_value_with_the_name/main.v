enum Color {
	red
	tag
}

fn (c Color) tag[T](x T) string {
	return '${int(c)}:${x}'
}

fn main() {
	c := Color.tag
	println(int(c))
	f := c.tag[int]
	println(f(5))
	println(Color.tag == c)
}
