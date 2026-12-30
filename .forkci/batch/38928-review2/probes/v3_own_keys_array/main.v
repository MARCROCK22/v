pub struct Square {}

pub type Shape = map[[2]int]string | Square

pub struct Item {
pub mut:
	n int
	list []Shape = [Shape{}]
}

fn main() {
	s := Item{}.list[0]
	if s is map[[2]int]string {
		println(s.len)
	}
}
