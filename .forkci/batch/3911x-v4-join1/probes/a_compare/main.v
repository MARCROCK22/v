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
	println(other.Color.red == Color.red.conv())
	println(Color.red.conv() == other.Color.blue)
}
