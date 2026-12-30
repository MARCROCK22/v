const size = 4

enum Level {
	a = size
	b = int(Level.a) + size
	c = 1
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
}
