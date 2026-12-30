enum Color {
	red
	blue
}

fn (v &Color) tag[T](x T) string {
	return '${*v}:${x}'
}

fn main() {
	v := Color.red
	f := unsafe { v.tag[int] }
	println(f(5))
}
