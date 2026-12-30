fn named(mut a [2]int) {
	old, k := a, 5
	a[0] = k
	println(old[0])
	println(a)
	println(a.str())
	println(sizeof(a))
}

fn main() {
	println('-- named')
	if true {
		mut v := [1, 2]!
		named(mut v)
		println(v)
	}
	println('-- literal')
	if true {
		mut v := [1, 2]!
		f := fn (mut a [2]int) {
			old, k := a, 5
			a[0] = k
			println(old[0])
			println(a)
			println(a.str())
			println(sizeof(a))
		}
		f(mut v)
		println(v)
	}
}
