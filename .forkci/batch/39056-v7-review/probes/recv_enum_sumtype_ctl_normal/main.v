enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

type Any = Color | int

fn (v Any) label[T](x T) string {
	return if v is int { 'int:${x}' } else { 'other:${x}' }
}

fn main() {
	c := Color.blue
	f := c.tag[int]
	println(f(5))
	v := Any(1)
	g := v.label[int]
	println(g(5))
}
