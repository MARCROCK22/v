fn main() {
	a := u32(4000000000)
	b := u64(a + a)
	c := u64(a) + u64(a)
	d := i64(int(1) << 20)
	e := u64(1) << 40
	f := -5
	g := i64(-5)
	println(b)
	println(c)
	println(d)
	println(e)
	println(f)
	println(g)
}
