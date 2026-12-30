fn main() {
	a := [sizeof(u32)]int{init: index * 2}
	println(a[0])
	println(a[3])
	b := [2 * sizeof(u16)]int{init: index + 1}
	println(b.len)
	println(b[3])
	n := 5
	c := [sizeof(u16)]int{init: n + index}
	println(c[1])
}
