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
	mut l := [other.Color.blue]
	l[0] = Color.red.conv()
	println(l[0])
}
