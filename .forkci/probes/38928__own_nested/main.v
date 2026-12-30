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

pub struct Outer {
pub:
	inner Item
}

pub struct Outer2 {
pub:
	inner Item = Item{
		n: 1
	}
	outer Outer
}

struct Mine {
	item  Item
	outer Outer2
}

fn main() {
	println(Outer{}.inner.shape.name())
	println(Outer2{}.inner.shape.name())
	println(Outer2{}.outer.inner.shape.name())
	println(Mine{}.item.shape.name())
	println(Mine{}.outer.outer.inner.shape.name())
}
