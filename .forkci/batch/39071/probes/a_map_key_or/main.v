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
	m := {
		Color.red: other.Color.red
	}
	mut c := other.Color.blue
	c = m[Color.red] or { other.Color.green }
	println(c)
}
