pub struct Square {}

pub type Shape = map[[2]int]string | Square

pub struct Item {
pub mut:
	n int
	shape Shape
}

fn main() {
	s := Shape{}
	if s is map[[2]int]string {
		println(s.len)
	}
}
