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
	println(Color.red.conv())
	mut c := other.Color.blue
	c = Color.red.conv()
	println(c)
}
