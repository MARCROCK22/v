enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn run[T](x T) {
	v := Color.blue
	f := v.tag[T]
	println(f(x))
}

fn main() {
	run(5)
	run('x')
}
