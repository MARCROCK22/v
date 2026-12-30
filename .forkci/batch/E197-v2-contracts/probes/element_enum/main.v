enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	v := Color.blue
	fs := [v.tag[int]]
	println(fs[0](5))
}
