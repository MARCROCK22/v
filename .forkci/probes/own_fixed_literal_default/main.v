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

pub struct In {
pub:
	a [2]Shape = [Shape{}, Shape{}]!
}


fn main() {
	i := In{}
	println(i.a[0] is Circle)
	println(i.a[1] is Circle)
}
