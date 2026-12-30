enum Color {
	red
	blue
}

fn (mut v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	mut v := Color.red
	f := v.tag[int]
	println(f(5))
}
