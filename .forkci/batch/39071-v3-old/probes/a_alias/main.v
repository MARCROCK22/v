import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

type Hue = Color

fn main() {
	mut c := other.Color.blue
	c = Hue.red.conv()
	println(c)
}
