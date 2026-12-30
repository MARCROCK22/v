import m

enum Level {
	a = m.size
	b = m.bits
	c = int(m.kind)
	d = m.more
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(Level.d))
}
