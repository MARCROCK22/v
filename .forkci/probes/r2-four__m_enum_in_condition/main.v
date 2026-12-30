enum Color {
	red
	green
	blue
}

enum Other {
	blue
	green
	red
}

fn returned(c Color) Other {
	return if c == .red { Other.red } else { Other.blue }
}

fn assigned(c Color) Other {
	mut o := Other.green
	o = if c == .red { Other.red } else { Other.blue }
	return o
}

fn main() {
	println(returned(Color.red))
	println(assigned(Color.red))
}
