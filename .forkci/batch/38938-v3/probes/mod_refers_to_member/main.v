import m

enum Level {
	a = m.size
	b = int(Level.a) + m.size
	c = 1
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
}
