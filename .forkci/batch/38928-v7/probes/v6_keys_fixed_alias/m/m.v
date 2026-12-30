module m

pub struct Square {}

pub type Cells = [2]map[[3]int]string

pub type Shape = Cells | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
