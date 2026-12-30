fn main() {
	b200 := u8(200)
	sum := b200 + b200
	back := u64(sum) + 1
	top := int(~u8(0)) - 1
	println(sum)
	println(back)
	println(top)
}
