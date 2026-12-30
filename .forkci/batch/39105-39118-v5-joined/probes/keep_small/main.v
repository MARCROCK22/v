const n = 70000
const sum = n + n
const remainder = sum % 999
const in_i32 = i32(n) * i32(n)
const in_u32 = u32(n) * u32(n)
const bits = n | 0xffff0000

fn main() {
	println(sum)
	println(remainder)
	println(in_i32)
	println(in_u32)
	println(bits)
}
