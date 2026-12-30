fn main() {
	a := u16(40000)
	add := u64(a + a)
	sub := u64(u16(1) - a)
	mul := u64(a * u16(3))
	not := u64(~a)
	println(add)
	println(sub)
	println(mul)
	println(not)
}
