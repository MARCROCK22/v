enum Color {
	red
	green
}

fn (c Color) label(s string) string {
	return s + c.str()
}

fn main() {
	c := Color.green
	p := &c
	f := p.label
	println(f('is '))
}
