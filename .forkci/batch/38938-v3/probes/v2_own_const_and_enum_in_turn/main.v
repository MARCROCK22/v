const size = int(Level.a) + 1

enum Level {
	a = 1
	b = size
	c
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(size)
}
