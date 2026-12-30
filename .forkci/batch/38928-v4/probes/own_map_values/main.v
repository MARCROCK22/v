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
	m := map[string]Item{}
	println(m['x'].shape.name())
	k := {'a': Item{}}
	println(k['a'].shape.name())
	println(k['b'].shape.name())
}
