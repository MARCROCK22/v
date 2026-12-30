import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

fn (p &Color) pconv() other.Color {
	return if *p == .red { other.Color.red } else { other.Color.blue }
}

fn main() {
	mut c := other.Color.blue
	c = Color.red.pconv()
	println(c)
}
