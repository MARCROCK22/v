module shapes

pub struct Square {}

pub type Grid = map[[2]int]string

pub type Shape = Grid | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}
