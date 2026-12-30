fn named(mut a &[]int) {
	old, k := a, 5
	a << k
	println(old.len)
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
			old, k := a, 5
			a << k
			println(old.len)
		}
		f(mut v)
		println(v.len)
	}
}
