module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn same[T](x T) T {
	return x
}

pub fn show[T](x T) {
	a := match true {
		true { x }
		else { same(x) }
	}
	println(a)
	b := unsafe { x }
	println(b)
	c := if true { same(x) } else { x }
	println(c)
	f := fn (q T) string {
		return '${q}'
	}
	println(f(x))
}
