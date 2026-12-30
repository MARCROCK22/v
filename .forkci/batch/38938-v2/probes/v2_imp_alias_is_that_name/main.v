import m
import u

const size = 100

enum Level {
	a = m.total
	b = m.total ** 2
	c = size
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(m.Own.a))
	println(int(u.Level.a))
}
