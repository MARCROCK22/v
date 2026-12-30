enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn run(v Color) {
	f := v.tag[int]
	println(f(5))
}

fn main() {
	run(Color.blue)
}
