fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Item {
pub:
	n     int
	shape Shape = Shape{}
}

struct Page {
	item Item
}

fn main() {
	s := Page{}.item.shape
	if s is Circle {
		println(s.radius)
	}
}
