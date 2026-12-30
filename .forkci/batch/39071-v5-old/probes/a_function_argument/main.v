import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn conv(c Color) other.Color {
	return c.conv()
}

fn main() {
	mut c := other.Color.blue
	c = conv(Color.red)
	println(c)
}
