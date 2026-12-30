fn named(mut n &int) {
	old, k := n, 2
	unsafe {
		*n += k
	}
	println(*old)
}

fn main() {
	println('-- named')
	if true {
		mut l := 1
		mut v := &l
		named(mut v)
		println(l)
	}
	println('-- literal')
	if true {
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
}
