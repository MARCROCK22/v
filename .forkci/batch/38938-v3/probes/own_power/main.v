const size = 4

enum Level {
	a = size ** 2
	b = 2 ** size + 1
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
}
