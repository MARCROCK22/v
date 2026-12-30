fn named(mut a &[2]int) {
	println(sizeof(a))
}

fn main() {
	println('-- named')
	if true {
		mut l := [1, 2]!
		mut v := unsafe { &l }
		named(mut v)
		println(l[0])
	}
	println('-- literal')
	if true {
		mut l := [1, 2]!
		mut v := unsafe { &l }
		f := fn (mut a &[2]int) {
			println(sizeof(a))
		}
		f(mut v)
		println(l[0])
	}
}
