module sizes

pub struct Conf {
pub:
	size int
	name string
	next []int
}

pub fn (c Conf) double() int {
	return c.size * 2
}

pub enum Kind {
	one
	two
}

pub type Meters = f64

pub fn (m Meters) str() string {
	return '${f64(m)}m'
}

pub type Value = int | string

pub interface Named {
	name string
}

pub const size = 1
pub const ratio = 2.5
pub const name = 'lib'
pub const words = ['a', 'bc']
pub const table = {
	'a': 5
}
pub const fixed = [7, 8]!
pub const conf = Conf{
	size: 3
	name: 'conf'
	next: [4, 5]
}
pub const width = Meters(1.5)
pub const value = Value('v')
pub const kind = Kind.two
pub const add = add_ten
pub const maybe = 6

pub fn add_ten(n int) int {
	return n + 10
}

pub fn hello() string {
	return 'hello'
}

pub fn check(n int) ?int {
	if n > 3 {
		return none
	}
	return n
}
