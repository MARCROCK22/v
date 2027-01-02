module keys

pub type Id = int

pub fn (i Id) str() string {
	return 'keys(${int(i)})'
}

pub fn show() {
	x := Id(7)
	println(x)
}
