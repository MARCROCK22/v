const a = u8(200)
const add = int(a + a)
const sub = int(u8(1) - a)
const mul = int(a * a)
const shl = int(a << 1)
const not = int(~a)
const neg = int(-a)

fn main() {
	println(add)
	println(sub)
	println(mul)
	println(shl)
	println(not)
	println(neg)
}
