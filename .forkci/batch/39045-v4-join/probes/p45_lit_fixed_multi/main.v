fn named(mut a &[2]int) {
	old, k := a, 5
	a[0] = k
	println(old[0])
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
			old, k := a, 5
			a[0] = k
			println(old[0])
		}
		f(mut v)
		println(l[0])
	}
}
