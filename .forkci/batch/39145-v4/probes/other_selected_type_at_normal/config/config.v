module config

pub struct Point {
pub:
	x int
}

@[inline]
@[description: 'static']
pub fn Point.at(first int) Point {
	return Point{
		x: first
	}
}

pub fn Point.plain() Point {
	return Point{}
}

@[description: 'method']
pub fn (p Point) add(second int) int {
	return p.x + second
}

