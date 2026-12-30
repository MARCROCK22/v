fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub struct Nothing {}

pub type Opt[T] = T | Nothing

pub struct Item {
pub:
	n int
	o Opt[Circle] = Opt[Circle]{}
}

fn main() {
	o := Item{}.o
	if o is Circle {
		println(o.radius)
	}
}
