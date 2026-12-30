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



fn main() {
	mut i := Item{}
	mut j := Item{}
	if mut i.shape is Circle {
		i.shape = Circle{radius: 3}
	}
	println(i.shape.name())
	println(j.shape.name())
	j.shape = Square{}
	println(j.shape.name())
	println(Item{} == Item{})
}
