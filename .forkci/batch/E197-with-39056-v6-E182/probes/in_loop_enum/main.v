enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	mut fs := []fn (int) string{}
	for v in [Color.blue, Color.red] {
		fs << v.tag[int]
	}
	for f in fs {
		println(f(5))
	}
}
