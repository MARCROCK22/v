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
	names := [other.Color.red, other.Color.blue]
	mut c := other.Color.blue
	c = names[int(Color.red)]
	println(c)
}
