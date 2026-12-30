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

pub struct Base {
pub:
	k     int
	shape Shape = Shape(Square{})
}

pub struct Emb {
	Base = Base{
		shape: Shape{}
	}
pub:
	n int
}


fn main() {
	println(Emb{}.shape.name())
	println(Emb{k: 1}.shape.name())
	println(Emb{k: 1}.k)
}
