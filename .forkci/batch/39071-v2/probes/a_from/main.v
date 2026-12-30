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
	mut c := other.Color.blue
	c = other.Color.from(int(Color.red) + 2)!
	println(c)
}
