import m

enum Level {
	a = m.size ** 2
	b = 2 ** m.size + 1
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
