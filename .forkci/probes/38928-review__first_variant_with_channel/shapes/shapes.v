module shapes


pub struct Circle {
pub:
	c chan int = chan int{cap: 2}
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}
