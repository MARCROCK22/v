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

pub struct Box[T] {
pub:
	v     T
	shape Shape = Shape{}
}

pub struct HasBox {
pub:
	box Box[int]
}

struct Own {
	b Box[string]
}

fn main() {
	println(Box[int]{}.shape.name())
	println(Box[string]{v: "a"}.shape.name())
	println(HasBox{}.box.shape.name())
	println(Own{}.b.shape.name())
}
