module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

fn (i Id) line() string {
	return '${i} ${i.str()}'
}

fn (mut i Id) grow() string {
	i = Id(int(i) + 1)
	return '${i}'
}

fn (i &Id) far() string {
	return '${*i}'
}

pub fn show() {
	mut x := Id(7)
	println(x.line())
	println(x.grow())
	println(x.far())
}
