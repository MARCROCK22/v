const a = i8(127)
const b = u16(8384)
const c = i16(30)
const k = int((a | b) + c)

fn f() int {
	return int((a | b) + c)
}

fn main() {
	println([k]u8{}.len)
	println([int((a | b) + c)]u8{}.len)
	println(k)
	println(f())
}
