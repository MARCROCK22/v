fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct List {
pub:
	names []string = ["b", "a"].sorted()
}

pub type Names = List | Square

pub struct Item {
pub:
	n int
	names Names = Names{}
}

fn main() {
	l := Item{}.names
	if l is List {
		println(l.names)
	}
}
