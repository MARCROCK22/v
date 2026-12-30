fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub type Group = Shape | int

pub struct Item {
pub:
	n int
	group Group = Group{}
}

fn main() {
	g := Item{}.group
	if g is Shape {
		if g is Circle {
			println(g.radius)
		}
	}
}
