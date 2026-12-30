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

pub struct Wrap {
pub:
	shape Shape = Shape{}
}

pub fn same(s Shape) Shape {
	return s
}

pub struct In {
pub:
	a []Shape          = [Shape{}, Square{}]
	b map[string]Shape = {'a': Shape{}}
	c Wrap             = Wrap{
		shape: Shape{}
	}
	d Wrap  = Wrap{}
	e Shape = same(Shape{})
	f []Shape = []Shape{len: 2, init: Shape{}}
}


fn main() {
	i := In{}
	println(i.a.map(it.name()))
	println(i.b['a'] or { Shape(Square{}) }.name())
	println(i.c.shape.name())
	println(i.d.shape.name())
	println(i.e.name())
	println(i.f.map(it.name()))
}
