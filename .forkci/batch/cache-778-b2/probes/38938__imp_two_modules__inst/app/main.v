import m
import n

enum Level {
	a = m.size
	b = n.size
	c = m.size + n.size
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
}
