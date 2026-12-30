module shapes

struct Maker {}

fn (m Maker) make() int {
	return 7
}

pub struct Circle {
pub:
	radius int = Maker{}.make()
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}
