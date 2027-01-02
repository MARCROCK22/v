module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	x := Id(7)
	println('${x}')
	println('a ${x} b')
}
