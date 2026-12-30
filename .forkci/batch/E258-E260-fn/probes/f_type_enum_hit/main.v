enum Color {
	red
	green
}

fn main() {
	x := Color.from('red') or { Color.green }
	println(x)
}
