const big = u32(0xf0000000)
const neg = i8(-8)
const byte = u8(200)

enum Level as i64 {
	a = big >> 28
	b = neg >> 1
	c = byte / 7
	d = neg % 3
	e = byte + byte
	f = i64(byte) + i64(byte)
	g = neg >>> 2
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
