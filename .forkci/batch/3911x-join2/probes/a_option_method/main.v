import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (c Color) opt() ?other.Color {
	return c.conv()
}

fn main() {
	mut c := other.Color.blue
	c = Color.red.opt() or { other.Color.green }
	println(c)
}
