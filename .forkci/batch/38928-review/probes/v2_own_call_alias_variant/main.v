fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub type Round = Circle

pub type Form = Round | Square

pub struct Item {
pub:
	n int
	form Form = Form{}
}

fn main() {
	println(Item{}.form)
}
