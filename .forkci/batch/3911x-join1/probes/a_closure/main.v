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
	f := fn () other.Color {
		return Color.red.conv()
	}
	println(f())
}
