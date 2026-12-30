const size = 4

enum Level as u16 {
	a = u16(size)
	b = u8(size + 1)
	c = u16(size) + 2
}

fn main() {
	println(u16(Level.a))
	println(u16(Level.b))
	println(u16(Level.c))
}
