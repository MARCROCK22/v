enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	v := Color.blue
	println(v.tag[int](5))
	println(v.tag('x'))
}
