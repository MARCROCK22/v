pub struct Square {}

pub type Grid = map[[2]int]string

pub type Shape = Grid | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	println(Item{}.shape is Grid)
}
