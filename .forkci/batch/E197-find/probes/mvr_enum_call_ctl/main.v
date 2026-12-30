enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

fn main() {
	v := Color.blue
	println(v.tag[int](5))
}
