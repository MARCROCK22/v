const a = u8(200)
const half = (a + a) / 2
const rest = (a + a) % 100
const right = (a + a) >> 1
const mask = (a + a) & 0xff
const mixed = (a + a) | 1

fn main() {
	println(half)
	println(rest)
	println(right)
	println(mask)
	println(mixed)
}
