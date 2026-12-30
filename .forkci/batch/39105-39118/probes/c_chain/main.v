const a = u8(250)
const b = a + 10
const c = b * 100
const d = c + b
const e = u32(d) + u32(c) + u32(b)

fn main() {
	println(b)
	println(c)
	println(d)
	println(e)
}
