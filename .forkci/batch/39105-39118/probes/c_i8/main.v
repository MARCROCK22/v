const a = i8(100)
const add = int(a + a)
const sub = int(-a - a)
const mul = int(a * a)
const shl = int(a << 1)
const not = int(~a)
const low = i8(-128)
const neg = int(-low)

fn main() {
	println(add)
	println(sub)
	println(mul)
	println(shl)
	println(not)
	println(neg)
}
