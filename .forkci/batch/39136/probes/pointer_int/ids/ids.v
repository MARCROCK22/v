module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	x := Id(7)
	p := &x
	println(*p)
	println('${*p}')
}
