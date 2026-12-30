import lib

struct Point {
pub:
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

fn main() {
	mut s := lib.Sum[Point]{Point{1}}
	s.add(Point{2})
	println(s.total.x)
}
