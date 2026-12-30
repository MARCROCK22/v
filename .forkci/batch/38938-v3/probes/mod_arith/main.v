import m

enum Level {
	a = m.size + 1
	b
	c = (m.size * 3) - 2
	d = -m.size
	e = m.size << 3
	f = m.size | 8
	g = 3 + m.size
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
