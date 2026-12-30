import lib

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x + b.x}
}

fn (p Point) score() int {
	return p.x * 100
}

fn main() {
	println(lib.f(Point{3}))
	println(lib.f(Point{1}))
}
