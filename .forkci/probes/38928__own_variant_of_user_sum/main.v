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


type Thing = Item | int

struct Uses {
	t Thing = Thing{}
}

fn main() {
	t := Thing{}
	if t is Item {
		println(t.shape.name())
	}
	println(Uses{}.t is Item)
}
