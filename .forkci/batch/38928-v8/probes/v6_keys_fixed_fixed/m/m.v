module m

pub struct Square {}

pub type Shape = [2][2]map[[3]int]string | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
