const ch = `a`
const hex = 0x1f
const bin = 0b101
const oct = 0o17
const sep = 1_000
const sz = sizeof(int)
const neg = -3

enum Level {
	a = hex
	b = bin
	c = oct
	d = sep
	e = neg
}

fn main() {
	println(int(Level.a))
	println(int(Level.b))
	println(int(Level.c))
	println(int(Level.d))
	println(int(Level.e))
}
