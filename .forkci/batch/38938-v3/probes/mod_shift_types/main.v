import m

enum Level as i64 {
	a = m.big >> 28
	b = m.neg >> 1
	c = m.byte / 7
	d = m.neg % 3
	e = m.byte + m.byte
	f = i64(m.byte) + i64(m.byte)
	g = m.neg >>> 2
}

fn main() {
	println(i64(Level.a))
	println(i64(Level.b))
	println(i64(Level.c))
	println(i64(Level.d))
	println(i64(Level.e))
	println(i64(Level.f))
	println(i64(Level.g))
}
