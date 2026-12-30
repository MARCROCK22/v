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
	n int
	shape ?Shape = Shape{}
}

fn main() {
	s := Item{}.shape or { panic("none") }
	if s is Circle {
		println(s.radius)
	}
}
