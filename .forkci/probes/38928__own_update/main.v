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
	other := Item{n: 1, shape: Square{}}
	println(Item{...other}.shape.name())
	println(Item{...other, n: 3}.shape.name())
	fresh := Item{}
	println(Item{...fresh, n: 3}.shape.name())
}
