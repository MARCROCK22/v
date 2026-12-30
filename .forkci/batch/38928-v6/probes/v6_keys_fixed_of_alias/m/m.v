module m

pub struct Square {}

pub type Cell = map[[3]int]string

pub type Shape = [2]Cell | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
