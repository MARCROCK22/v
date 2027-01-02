module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn same[T](x T) T {
	return x
}

fn next(n int) Id {
	return Id(n + 1)
}

pub fn show[T](x T) {
	y := same(x)
	println(y)
	z := next(6)
	println(z)
	w := Id(8)
	println(w)
	v := x
	println(v)
}
