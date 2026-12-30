fn main() {
	a := i16(30000)
	add := i64(a + a)
	mul := i64(a * i16(3))
	shl := i64(a << 1)
	println(add)
	println(mul)
	println(shl)
}
