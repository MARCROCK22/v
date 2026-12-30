const size = $d('size', 4)
const twice = size * 2 + 1

enum Level {
	a = size
	b = twice
}

fn main() {
	println("${int(Level.a)} ${int(Level.b)}")
}
