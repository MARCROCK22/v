fn named(mut a &[]int) {
	println(a.len + a[1])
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
			println(a.len + a[1])
		}
		f(mut v)
		println(v.len)
	}
}
