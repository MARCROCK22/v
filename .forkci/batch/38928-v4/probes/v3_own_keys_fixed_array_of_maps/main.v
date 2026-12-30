pub struct Square {}

pub type Shape = [2]map[[3]int]string | Square

pub struct Item {
pub mut:
	n int
	shape Shape = Shape{}
}

fn main() {
	println(Item{}.shape is Square)
}
