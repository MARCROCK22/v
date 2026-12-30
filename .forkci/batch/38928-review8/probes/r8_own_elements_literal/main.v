const size = 3

pub enum Kind {
	a
	b = 5
}

pub interface Get {
	get() int
}

pub fn (kind Kind) get() int {
	return int(kind)
}

pub struct Circle {
pub:
	v []int = [1, 2].map(it + size)
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	s := []Item{len: 2}[1].shape
	if s is Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
