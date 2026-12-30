fn main() {
	mut a := 7
	p := &a
	unsafe {
		n := 3
		*p += 5
		println(n)
	}
	println(a)
}
