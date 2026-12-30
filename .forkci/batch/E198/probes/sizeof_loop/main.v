fn main() {
	mut n := 0
	for v in [sizeof(u32)]int{init: 7} {
		n += v
	}
	println(n)
	a := [sizeof(u32)]int{init: index}
	println(a[1..3])
	println(3 in a)
}
