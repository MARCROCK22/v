import other

enum Color {
	red
	green
	blue
}

fn convert(c Color) other.Color {
	return if c == Color.red { other.Color.red } else { other.Color.blue }
}

fn main() {
	println(convert(Color.red))
}
