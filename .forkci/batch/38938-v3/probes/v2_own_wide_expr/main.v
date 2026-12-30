const max = u64(0xffffffffffffffff)
const high = u64(1) << 63

enum Level as u64 {
	a = max >> 60
	b = max / 5
	c = max % 10
	d = max - 2
	e = high | 1
	f = max & 0xff
	g = ~high
	h = max >>> 1 << 1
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
