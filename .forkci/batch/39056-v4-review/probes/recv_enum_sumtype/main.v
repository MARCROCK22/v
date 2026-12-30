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

fn run[A](c Color, v Any, a A) {
	f := c.tag[A]
	println(f(a))
	g := v.label[A]
	println(g(a))
}

fn main() {
	run(Color.blue, Any(1), 1.5)
	run(Color.red, Any(Color.red), 's')
}
