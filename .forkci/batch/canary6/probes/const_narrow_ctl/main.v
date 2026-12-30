fn main() {
	b200 := u8(200)
	zero := u8(0)
	w40000 := u16(40000)
	low := i8(-128)
	sum := b200 + b200
	println(sum)
	println(u64(sum) + 1)
	println(int(~zero) - 1)
	println((b200 + b200) / 2)
	println(b200 + b200 == u8(144))
	println(u64(w40000 + w40000))
	println(int(-low))
	println(u64(b200 + b200) + 1)
}
