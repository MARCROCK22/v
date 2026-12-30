pub struct Square {}

pub type Shape = map[[2]int]string | Square

pub type Group = Shape | int

pub struct Item {
pub mut:
	n int
	group Group = Group{}
}

fn main() {
	println(Item{}.group is Shape)
}
