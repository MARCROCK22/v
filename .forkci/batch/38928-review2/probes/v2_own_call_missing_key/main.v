fn unused_elsewhere() int {
	return 7
}

pub struct Circle {
pub:
	radius int = unused_elsewhere()
}

pub struct Square {}

pub type Shape = Circle | Square


fn main() {
	m := map[string]Shape{}
	s := m['x'] or { Shape{} }
	if s is Circle {
		println(s.radius)
	}
}
