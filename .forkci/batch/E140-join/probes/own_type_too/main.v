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
	println(lib.f(Point{1}, Point{2}).x)
	println(lib.f(lib.Point{1}, lib.Point{2}).x)
}
