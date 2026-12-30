import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn main() {
	x := Color.red
	mut c := other.Color.blue
	c = if x == Color.red { other.Color.red } else { other.Color.green }
	println(c)
}
