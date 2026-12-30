import other

enum Color {
	red
	green
	blue
}

fn (c Color) convert() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn main() {
	println(Color.red.convert())
}
