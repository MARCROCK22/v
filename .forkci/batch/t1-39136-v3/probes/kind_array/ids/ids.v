module ids

pub type Id = []int

pub fn (i Id) str() string {
	return '${i.len} items'
}

pub fn show() {
	x := Id([1, 2])
	println(x)
	println('${x}')
}
