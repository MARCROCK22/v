module shapes

pub struct Square {}

pub type Shape = chan int | Square

pub struct Item {
pub mut:
	shape Shape = Shape{}
}
