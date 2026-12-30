fn main() {
	a := u8(200)
	b := [int(a + a), int(~a)]
	c := [u64(a + a), u64(~a)]!
	println(b)
	println(c)
}
