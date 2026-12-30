const size = 4

enum Level {
	a = size + 1
	b
	c = (size * 3) - 2
	d = -size
	e = size << 3
	f = size | 8
	g = 3 + size
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(Level.d))
	println(int(Level.e))
	println(int(Level.f))
	println(int(Level.g))
}
