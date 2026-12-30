import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (c Color) try() !other.Color {
	return c.conv()
}

fn main() {
	mut c := other.Color.blue
	c = Color.red.try()!
	println(c)
}
