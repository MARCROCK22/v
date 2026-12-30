enum Color {
	red
	blue
}

fn (c Color) tag(x int) string {
	return '${c}:${x}'
}

fn main() {
	v := Color.blue
	f := v.tag
	println(f(5))
}
