import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (c Color) mix(d Color, o other.Color) other.Color {
	return if c == d { o } else { other.Color.red }
}

fn main() {
	mut c := other.Color.red
	c = Color.blue.mix(Color.blue, other.Color.blue)
	println(c)
}
