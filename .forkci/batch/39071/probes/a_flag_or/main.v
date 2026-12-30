import other

@[flag]
enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c.has(.red) { other.Color.red } else { other.Color.blue }
}

fn main() {
	mut c := other.Color.blue
	c = (Color.red | Color.green).conv()
	println(c)
}
