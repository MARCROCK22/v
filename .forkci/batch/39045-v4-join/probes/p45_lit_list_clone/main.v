fn named(mut a &[]int) {
	b := a.clone()
	a << 4
	println(b.len)
}

fn main() {
	println('-- named')
	if true {
		mut l := [1, 2]
		mut v := &l
		named(mut v)
		println(v.len)
	}
	println('-- literal')
	if true {
		mut l := [1, 2]
		mut v := &l
		f := fn (mut a &[]int) {
			b := a.clone()
			a << 4
			println(b.len)
		}
		f(mut v)
		println(v.len)
	}
}
