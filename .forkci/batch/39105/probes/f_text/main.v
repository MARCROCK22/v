fn main() {
	a := u8(200)
	b := '${a + a} ${u64(a + a)}'
	println(b)
}
