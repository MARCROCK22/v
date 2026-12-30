enum Color {
	red
	blue
}

fn (c Color) tag[T](x T) string {
	return '${c}:${x}'
}

fn main() {
	v := Color.blue
	f := v.tag[int]
	println(f(5))
}
