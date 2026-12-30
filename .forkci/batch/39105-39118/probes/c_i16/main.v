const a = i16(30000)
const add = i64(a + a)
const mul = i64(a * i16(3))
const shl = i64(a << 1)

fn main() {
	println(add)
	println(mul)
	println(shl)
}
