module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids-id(${int(i)})'
}

pub type Width = int

pub fn (w Width) str() string {
	return 'ids-w(${int(w)})'
}

pub fn show[T](x T) {
	make := fn () Width {
		return Width(9)
	}
	w := make()
	println('${x} ${w}')
}
