import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (c &Color) pconv() other.Color {
	return if *c == .red { other.Color.red } else { other.Color.blue }
}

fn main() {
	println(Color.red.conv())
	println(Color.red.pconv())
}
