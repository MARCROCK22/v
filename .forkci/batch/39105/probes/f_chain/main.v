fn main() {
	a := u8(250)
	b := a + 10
	c := b * 100
	d := c + b
	e := u32(d) + u32(c) + u32(b)
	println(b)
	println(c)
	println(d)
	println(e)
}
