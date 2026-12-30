pub struct Circle {
pub:
	radius int = 7
}

pub struct Square {}

pub type Shape = Circle | Square

pub fn (s Shape) name() string {
	return match s {
		Circle { 'circle ${s.radius}' }
		Square { 'square' }
	}
}

pub struct Item {
pub mut:
	n     int
	shape Shape = Shape{}
}


__global one = Item{}
__global two Item
__global three = &Item{}

fn main() {
	println(one.shape.name())
	println(two.shape.name())
	println(three.shape.name())
}
