enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	v := Color.blue
	f := v.tag[int]
	println(f(5))
}
