fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

fn counted() int {
	println("call")
	return 7
}

pub struct Once {
pub:
	n int = counted()
}

pub type Counter = Once | Square

pub struct Item {
pub:
	n int
	c Counter = Counter{}
}

fn main() {
	c := Item{}.c
	if c is Once {
		println(c.n)
	}
}
