module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn text[T](x T) string {
	y := x
	z := Id(5)
	return '${x} ${y} ${z}'
}

pub fn show[T](x T) {
	y := x
	println(x)
	println(y)
	println(Id(6))
}
