import other

enum Color {
	red
	green
	blue
}

fn (c Color) conv() other.Color {
	return if c == .red { other.Color.red } else { other.Color.blue }
}

struct Hold {
	c other.Color = Color.red.conv()
}

fn main() {
	l := []Hold{len: 1}
	println(l[0].c)
}
