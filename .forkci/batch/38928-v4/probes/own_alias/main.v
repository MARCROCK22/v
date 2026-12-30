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

pub type Figure = Shape

pub struct Al {
pub:
	a Figure = Figure{}
	b Shape  = Figure{}
	c Figure = Shape{}
}


fn main() {
	a := Al{}
	println(a.a is Circle)
	println(a.b is Circle)
	println(a.c is Circle)
}
