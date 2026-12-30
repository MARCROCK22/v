module m

pub struct Square {}

pub struct Item {
pub mut:
	n     int
	cells [2]map[[3]int]string
}

pub type Shape = Item | Square

pub struct Top {
pub:
	shape Shape = Shape{}
}
