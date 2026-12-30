fn main() {
	mut a := [sizeof(u32)]int{}
	println(a[3])
	a = [sizeof(u32)]int{init: 8}
	println(a[3])
	mut rows := [][sizeof(u16)]int{}
	rows << [sizeof(u16)]int{init: 6}
	println(rows[0][1])
}
