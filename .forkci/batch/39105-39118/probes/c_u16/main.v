const a = u16(40000)
const add = u64(a + a)
const sub = u64(u16(1) - a)
const mul = u64(a * u16(3))
const not = u64(~a)

fn main() {
	println(add)
	println(sub)
	println(mul)
	println(not)
}
