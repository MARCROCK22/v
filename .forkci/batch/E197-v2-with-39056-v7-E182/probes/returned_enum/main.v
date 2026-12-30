enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn make() fn (int) string {
	v := Color.blue
	return v.tag[int]
}

fn main() {
	f := make()
	println(f(5))
}
