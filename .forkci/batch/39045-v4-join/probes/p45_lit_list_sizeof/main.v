fn named(mut a &[]int) {
	println(sizeof(a))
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
			println(sizeof(a))
		}
		f(mut v)
		println(v.len)
	}
}
