import m

enum Level as u8 {
	a = m.all
	b = m.all - 1
	c = ~m.low - 1
	d = ~u8(4)
}

fn main() {
	println(u8(Level.a))
	println(u8(Level.b))
	println(u8(Level.c))
	println(u8(Level.d))
}
