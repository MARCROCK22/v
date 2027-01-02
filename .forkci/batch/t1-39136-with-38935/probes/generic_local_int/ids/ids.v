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

pub fn show() {
	println(text(Id(7)))
	println(text(3))
}
