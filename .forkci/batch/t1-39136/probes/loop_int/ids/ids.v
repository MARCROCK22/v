module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	for x in [Id(7), Id(8)] {
		println(x)
	}
	for i, x in [Id(9)] {
		println('${i} ${x}')
	}
}
