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

fn (a Point) < (b Point) bool {
	return a.x < b.x
}

fn main() {
	println(lib.f(Point{1}, Point{2}).map(it.x))
}
