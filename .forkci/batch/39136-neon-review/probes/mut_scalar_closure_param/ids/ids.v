module ids

pub type Id = int

pub fn (i Id) str() string {
	return 'ids(${int(i)})'
}

pub fn run() {
	f := fn (mut x Id) string {
		x = Id(9)
		return '${x}'
	}
	mut v := Id(1)
	println(f(mut v))
}
