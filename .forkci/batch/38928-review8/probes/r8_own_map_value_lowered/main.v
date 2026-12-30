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
	m map[string]Shape = {
		'x': Shape{}
	}
}

fn main() {
	s := Item{}.m['x'] or { panic('none') }
	if s is Circle {
		println(s.v)
	} else {
		println('no variant')
	}
}
