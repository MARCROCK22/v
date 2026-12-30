module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub type Key = Id

pub fn show() {
	x := Key(7)
	println(x)
	println('${x}')
	println(Key(8))
}
