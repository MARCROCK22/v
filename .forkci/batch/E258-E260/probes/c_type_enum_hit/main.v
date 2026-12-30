enum Color {
	red
	green
}

const x = Color.from('red') or { Color.green }

fn main() {
	println(x)
}
