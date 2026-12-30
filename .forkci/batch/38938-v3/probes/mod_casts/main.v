import m

enum Level as u16 {
	a = u16(m.size)
	b = u8(m.size + 1)
	c = u16(m.size) + 2
}

fn main() {
	println(u16(Level.a))
	println(u16(Level.b))
	println(u16(Level.c))
}
