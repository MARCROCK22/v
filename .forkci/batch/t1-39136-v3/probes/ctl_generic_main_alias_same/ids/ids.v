module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show[T](x T) {
	y := x
	f := fn (v T) string {
		return '${v}'
	}
	println('${x} ${y} ${f(x)}')
}
