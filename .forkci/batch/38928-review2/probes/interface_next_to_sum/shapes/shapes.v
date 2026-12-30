module shapes


pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}

pub interface Named {
	name() string
}

pub fn (c Circle) name() string {
	return 'c${c.radius}'
}

pub struct Both {
pub:
	named Named = Circle{}
	shape Shape = Shape{}
}
