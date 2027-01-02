module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	mut x := Id(7)
	x = Id(8)
	println(x)
	println('${x}')
}
