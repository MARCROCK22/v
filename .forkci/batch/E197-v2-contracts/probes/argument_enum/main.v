enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn use(f fn (int) string) {
	println(f(5))
}

fn main() {
	v := Color.blue
	use(v.tag[int])
}
