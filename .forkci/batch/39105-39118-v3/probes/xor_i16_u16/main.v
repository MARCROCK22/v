const a = i16(256)
const b = u16(40000)
const k = int(a ^ b)

fn f() int {
	return int(a ^ b)
}

fn main() {
	println([k]u8{}.len)
	println([int(a ^ b)]u8{}.len)
	println(k)
	println(f())
}
