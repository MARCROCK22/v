enum Color {
	red
	green
}

fn main() {
	x := Color.from('blue') or { Color.green }
	println(x)
}
