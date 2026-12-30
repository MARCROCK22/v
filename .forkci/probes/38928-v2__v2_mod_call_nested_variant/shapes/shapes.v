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

pub struct Holder {
pub:
	circle Circle
}

pub type Deep = Holder | Square

pub struct Item {
pub:
	n int
	deep Deep = Deep{}
}
