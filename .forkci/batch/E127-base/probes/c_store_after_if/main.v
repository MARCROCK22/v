fn main() {
	mut a := 7
	p := &a
	unsafe {
		n := if a > 5 { 3 } else { 4 }
		*p = 5
		println(n)
	}
	println(a)
}
