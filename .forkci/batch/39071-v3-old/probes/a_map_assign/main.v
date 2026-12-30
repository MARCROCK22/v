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
	mut m := map[string]other.Color{}
	m['a'] = Color.red.conv()
	println(m['a'])
}
