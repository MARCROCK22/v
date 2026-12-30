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
	make fn () Shape = fn () Shape {
		return Shape{}
	}
}

fn main() {
	s := Item{}.make()
	if s is Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
