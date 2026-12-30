fn main() {
	a := u8(200)
	same := a + a == u8(144)
	less := a + a < a
	both := a + a < a && ~a == u8(55)
	println(same)
	println(less)
	println(both)
}
