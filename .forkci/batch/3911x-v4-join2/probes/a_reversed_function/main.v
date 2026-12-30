import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn back(c other.Color) Color {
	return if c == .red { Color.red } else { Color.blue }
}

fn main() {
	mut c := Color.blue
	c = back(other.Color.red)
	println(c)
}
