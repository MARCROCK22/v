fn named(mut p voidptr) {
	old, _ := p, 1
	single := p
	p = unsafe { nil }
	println(old == single)
	println(isnil(old))
}

fn main() {
	println('-- named')
	if true {
		mut l := 1
		mut v := voidptr(&l)
		named(mut v)
		println(isnil(v))
	}
	println('-- literal')
	if true {
		mut l := 1
		mut v := voidptr(&l)
		f := fn (mut p voidptr) {
			old, _ := p, 1
			single := p
			p = unsafe { nil }
			println(old == single)
			println(isnil(old))
		}
		f(mut v)
		println(isnil(v))
	}
}
