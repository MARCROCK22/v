module mod

pub struct Point {
pub:
	x int
	y int
}

pub fn (p Point) sum() int {
	return p.x + p.y
}

pub struct Info {
pub:
	origin Point
}

pub const shape = Info{Point{1, 2}}

pub fn total() int {
	f := shape.origin.sum
	return f()
}
