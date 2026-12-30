module config

pub struct Point {
pub:
	x int
}

@[noted]
pub fn (p Point) add(second int) int {
	return p.x + second
}

@[marked]
pub fn Point.at(first int) Point {
	return Point{
		x: first
	}
}
