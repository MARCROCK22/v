import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn ret() ?other.Color {
	return Color.red.conv()
}

fn main() {
	println(ret() or { other.Color.blue })
}
