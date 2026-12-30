fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Obj {
pub:
	n int = unused_elsewhere()
	list []Json
}

pub type Json = Obj | int

pub struct Item {
pub:
	n int
	j Json = Json{}
}

fn main() {
	j := Item{}.j
	if j is Obj {
		println(j.n)
		println(j.list.len)
	}
}
