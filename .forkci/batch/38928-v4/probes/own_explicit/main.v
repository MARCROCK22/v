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

pub struct E1 {
pub:
	a Shape = Shape(Circle{})
	b Shape = Circle{
		radius: 2
	}
	c Shape = Shape(Square{})
	d Shape = Square{}
	e Shape
}


fn main() {
	e := E1{}
	println([e.a, e.b, e.c, e.d, e.e].map(it.name()))
}
