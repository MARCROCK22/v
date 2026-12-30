module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn show() {
	println(Id(7).str())
}
