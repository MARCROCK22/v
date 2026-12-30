import lib

type Point = f64 | int

fn (p Point) next() Point {
	return if p is int { Point(p + 1) } else { Point(0) }
}

fn main() {
	println(lib.f(Point(1)))
}
