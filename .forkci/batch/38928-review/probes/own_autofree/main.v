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

pub struct Rich {
pub:
	tags  []string       = ['a', 'b']
	names map[string]int = {'x': 1}
	item  Item
	fixed [3]int = [1, 2, 3]!
}

pub type Sum = Rich | Square

pub struct Has {
pub:
	k   int
	sum Sum = Sum{}
}


fn main() {
	s := Has{}.sum
	if s is Rich {
		println(s.tags)
		println(s.names)
		println(s.item.shape.name())
		println(s.fixed)
	}
	println(Has{k: 1}.sum is Square)
	println([]Has{len: 2}[1].sum)
}
