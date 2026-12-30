fn main() {
	a := [sizeof(u32)]int{}
	println(a[3])
	b := [sizeof(u16)]string{}
	println(b[1].len)
}
