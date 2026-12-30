import m

enum Level as u64 {
	a = m.max >> 60
	b = m.max / 5
	c = m.max % 10
	d = m.max - 2
	e = m.high | 1
	f = m.max & 0xff
	g = ~m.high
	h = m.max >>> 1 << 1
}

fn main() {
	println(u64(Level.a))
	println(u64(Level.b))
	println(u64(Level.c))
	println(u64(Level.d))
	println(u64(Level.e))
	println(u64(Level.f))
	println(u64(Level.g))
	println(u64(Level.h))
}
