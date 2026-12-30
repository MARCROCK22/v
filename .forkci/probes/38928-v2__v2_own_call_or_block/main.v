fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square

pub fn get(ok bool) ?Shape {
	if ok {
		return Square{}
	}
	return none
}

fn main() {
	s := get(false) or { Square{} }
	println(s is Square)
}
