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
	x := 1
	mut c := other.Color.blue
	c = match x {
		1 { Color.red.conv() }
		else { other.Color.green }
	}
	println(c)
}
