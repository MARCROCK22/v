const max = u64(0xffffffffffffffff)
const high = u64(1) << 63
const half = max >> 1
const third = max / 3
const rest = max % 1000
const low = max & 0xff
const near = max - 1

enum Level as u64 {
	a = high
	b = half
	c = third
	d = rest
	e = low
	f = near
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
