fn named(mut a &[]int) {
	a[0] = 6
	println(a[0])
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
			a[0] = 6
			println(a[0])
		}
		f(mut v)
		println(v.len)
	}
}
