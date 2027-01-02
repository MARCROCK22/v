module users

import ids { Id }

pub fn same[T](x T) T {
	return x
}

pub fn show[T](x T) {
	y := x
	println(y)
	z := same(x)
	println(z)
	println(x)
	a := match true {
		true { x }
		else { same(x) }
	}
	println(a)
}

pub fn own() Id {
	return Id(5)
}
