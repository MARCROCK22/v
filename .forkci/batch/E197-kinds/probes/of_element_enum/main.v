enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	vs := [Color.red, Color.blue]
	f := vs[1].tag[int]
	println(f(5))
}
