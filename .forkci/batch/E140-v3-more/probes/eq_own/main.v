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

fn (a Point) == (b Point) bool {
	return a.x % 10 == b.x % 10
}

fn main() {
	println(lib.f(Point{10}, Point{2}))
}
