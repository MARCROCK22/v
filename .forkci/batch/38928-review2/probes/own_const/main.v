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


struct Mine {
	item Item
}

const item = Item{}
const items = [Item{}]
const outer = Mine{}

fn main() {
	println(item.shape.name())
	println(items[0].shape.name())
	println(outer.item.shape.name())
}
