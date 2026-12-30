module lib

pub struct Point {
pub:
	x int
	y int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x, a.y}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x, a.y}
}

fn (a Point) < (b Point) bool {
	return a.x < b.x
}

fn (a Point) == (b Point) bool {
	return a.x == b.x
}

pub fn run() string {
	mut ps := [Point{1, 2}, Point{2, 2}]
	ps[1] += Point{3, 4}
	return '${ps[0].x} ${ps[1].x}'
}
