const b200 = u8(200)
const w40000 = u16(40000)
const low = i8(-128)
const half = (b200 + b200) / 2
const same = b200 + b200 == u8(144)
const wide = u64(w40000 + w40000)
const neg = int(-low)
const less = u64(u8(1) - u8(2))
const direct = u64(b200 + b200) + 1

fn main() {
	println(half)
	println(same)
	println(wide)
	println(neg)
	println(less)
	println(direct)
}
