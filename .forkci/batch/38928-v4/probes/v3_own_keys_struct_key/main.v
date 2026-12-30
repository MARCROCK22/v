pub struct Dot {
	x int
}

pub struct Square {}

pub type Shape = map[[2]string][]Dot | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	println(Item{}.shape is Square)
}
