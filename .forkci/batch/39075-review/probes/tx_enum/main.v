enum Color {
	red
	green
}

fn text(mut a ?Color) string {
	if a != none {
		return '${a}'
	}
	return 'none'
}

fn main() {
	mut p := ?Color(Color.green)
	println(text(mut p))

	p = none
	println(text(mut p))
}
