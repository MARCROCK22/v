fn main() {
	mut l := 1
	mut v := &l
	f := fn (mut n &int) {
		old, k := n, 2
		unsafe {
			*n += k
		}
		println(*old)
	}
	f(mut v)
	println(l)
}
