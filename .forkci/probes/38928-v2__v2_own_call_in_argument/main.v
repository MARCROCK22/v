fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

fn radius_of(s Shape) int {
	return if s is Circle { s.radius } else { -1 }
}

pub struct Item {
pub:
	n int
	r int = radius_of(Shape{})
}

fn main() {
	println(Item{}.r)
}
