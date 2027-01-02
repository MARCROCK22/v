module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn (mut i Id) bump_show() {
	i = Id(int(i) + 1)
	println(i)
	println('${i}')
	println(i.str())
}

pub fn run() {
	mut v := Id(6)
	v.bump_show()
}
