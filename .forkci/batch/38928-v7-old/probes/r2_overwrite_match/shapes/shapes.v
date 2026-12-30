module shapes

pub struct Circle {
pub:
	n int = match 7 { 7 { 1 } else { 2 } }
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
