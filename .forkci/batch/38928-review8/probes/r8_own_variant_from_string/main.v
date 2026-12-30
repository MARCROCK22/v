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
	v Kind = Kind.from_string('b') or { Kind.a }
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	s := Item{}.shape
	if s is Circle {
		println(int(s.v))
	} else {
		println('no variant')
	}
}
