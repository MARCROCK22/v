import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (c Color) self() Color {
	return c
}

fn main() {
	mut c := other.Color.blue
	c = Color.red.self().conv()
	println(c)
}
