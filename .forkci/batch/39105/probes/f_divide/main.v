fn main() {
	a := u8(200)
	half := (a + a) / 2
	rest := (a + a) % 100
	right := (a + a) >> 1
	mask := (a + a) & 0xff
	mixed := (a + a) | 1
	println(half)
	println(rest)
	println(right)
	println(mask)
	println(mixed)
}
