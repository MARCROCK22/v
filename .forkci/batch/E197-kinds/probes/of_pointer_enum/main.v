enum Color {
	red
	blue
}

fn (v Color) tag[T](x T) string {
	return '${v}:${x}'
}

fn main() {
	v := Color.blue
	p := &v
	f := p.tag[int]
	println(f(5))
}
