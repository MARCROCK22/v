enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	mut v := Color.blue
	f := v.tag[int]
	v = Color.red
	println(f(5))
	println(v.tag[int](5))
}
