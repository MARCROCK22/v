import m

enum Level {
	a = m.hex
	b = m.bin
	c = m.oct
	d = m.sep
	e = m.neg
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(Level.d))
	println(int(Level.e))
}
