const a = i8(127)
const b = u16(8384)
const k = int(b | a)

fn f() int {
	return int(b | a)
}

fn main() {
	println([k]u8{}.len)
	println([int(b | a)]u8{}.len)
	println(k)
	println(f())
}
