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
	shape Shape = Shape{}
}

pub struct Emb {
	Base
pub:
	n int
}

struct Mine {
	Base
	m int
}

fn main() {
	println(Emb{}.shape.name())
	println(Emb{n: 1}.shape.name())
	println(Mine{}.shape.name())
	println(Mine{m: 2}.shape.name())
	println(Mine{k: 2}.shape.name())
	println(Emb{k: 2}.shape.name())
}
