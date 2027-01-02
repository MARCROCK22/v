module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	x := Id(7)
	println(x + Id(1))
	println('${x + Id(1)}')
	y := x + Id(2)
	println(y)
}
