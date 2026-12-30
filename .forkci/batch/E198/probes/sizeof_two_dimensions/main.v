fn main() {
	a := [sizeof(u16)][2]int{init: [2]int{init: 5}}
	println(a[1][1])
	b := [2][sizeof(u16)]int{init: [sizeof(u16)]int{init: index + 3}}
	println(b[1][0])
	println(b[1][1])
	c := [sizeof(u16)][sizeof(u32)]int{init: [sizeof(u32)]int{init: index}}
	println(c[1][3])
	d := [sizeof(u16)][2]int{init: [index, 8]!}
	println(d[1][0])
	println(d[1][1])
}
