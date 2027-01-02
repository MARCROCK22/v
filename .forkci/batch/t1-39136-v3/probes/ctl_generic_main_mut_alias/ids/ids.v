module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show_mut[T](mut x T) {
	println(x)
	println('${x}')
}
