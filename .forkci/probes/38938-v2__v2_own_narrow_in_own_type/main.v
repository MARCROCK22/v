const all = ~u8(0)
const low = u8(1)

enum Level as u8 {
	a = all
	b = all - 1
	c = ~low - 1
	d = ~u8(4)
}

fn main() {
	println(u8(Level.a))
	println(u8(Level.b))
	println(u8(Level.c))
	println(u8(Level.d))
}
