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
	mut l := []other.Color{}
	l = [Color.red, Color.blue].map(it.conv())
	println(l)
	l = [Color.red].filter(it == Color.red).map(it.conv())
	println(l)
	m := {
		'a': [Color.red.conv()]
	}
	println(m)
}
