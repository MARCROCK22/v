module shapes


pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = map[string]int | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}
