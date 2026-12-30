import lib

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

fn (p Point) two() (Point, Point) {
	return Point{p.x + 10}, Point{p.x + 1}
}

fn main() {
	println(lib.f(Point{1}, Point{2}).x)
}
