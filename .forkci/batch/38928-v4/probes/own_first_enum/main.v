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

pub enum Color {
	red = 5
	blue
}

pub type Sum = Color | Square

pub struct Has {
pub:
	k   int
	sum Sum = Sum{}
}


fn main() {
	s := Has{}.sum
	if s is Color {
		println(s)
		println(int(s))
	}
	println(Has{k: 1}.sum is Square)
	println([]Has{len: 2}[1].sum)
}
