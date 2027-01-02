module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

const first = Id(7)

pub fn show() {
	println(first)
	println('${first}')
}
