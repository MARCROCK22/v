import m

const size = 9

enum Level {
	a = m.size
	b = size
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
