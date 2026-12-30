module shapes

fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Dot {
pub:
	x int = 7
}

pub type Mark = Dot | Square

pub struct Item {
pub:
	n int
	mark &Mark = &Mark{}
}
