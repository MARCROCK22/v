enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	f := Color.blue.tag[int]
	println(f(5))
}
