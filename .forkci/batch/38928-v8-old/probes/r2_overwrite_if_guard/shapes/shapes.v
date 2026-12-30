module shapes

fn find(n int) ?int {
	return if n > 0 { n } else { none }
}

pub struct Circle {
pub:
	n int = if x := find(1) { x } else { 0 }
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}
