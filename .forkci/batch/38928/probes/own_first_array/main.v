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


pub type Sum = []int | Square

pub struct Has {
pub:
	k   int
	sum Sum = Sum{}
}


fn main() {
	s := Has{}.sum
	if s is []int {
		println(s.len)
		mut c := s.clone()
		c << 3
		println(c)
	}
	println(Has{k: 1}.sum is Square)
	println([]Has{len: 2}[1].sum)
}
