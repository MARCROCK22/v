import m

enum Level as u64 {
	a = m.high
	b = m.half
	c = m.third
	d = m.rest
	e = m.low
	f = m.near
	g
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
	println(u64(Level.c))
	println(u64(Level.d))
	println(u64(Level.e))
	println(u64(Level.f))
	println(u64(Level.g))
}
