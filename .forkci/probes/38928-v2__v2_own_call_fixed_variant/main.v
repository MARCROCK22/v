fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub type Row = [2]Circle | Square

pub struct Item {
pub:
	n int
	row Row = Row{}
}

fn main() {
	r := Item{}.row
	if r is [2]Circle {
		println(r[1].radius)
	}
}
