module shapes

pub struct Circle {
pub:
	radius int = 7
}

pub struct Box[T] {
pub:
	v T
}

pub struct Item {
pub:
	n int
	b Box[Circle] = Box[Circle]{}
}
