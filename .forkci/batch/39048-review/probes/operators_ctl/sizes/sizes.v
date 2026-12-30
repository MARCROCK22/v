module sizes

pub struct Conf {
pub:
	size int
	name string
	next []int
}

pub enum Kind {
	one
	two
}

pub const size = 1
pub const name = 'lib'
pub const words = ['a', 'bc']
pub const conf = Conf{
	size: 3
	name: 'conf'
	next: [4, 5]
}
pub const kind = Kind.two
pub const ready = true

pub fn twice(n int) int {
	return n * 2
}
