import lib
import other

struct Point {
	x int
}

fn (a Point) + (b Point) Point {
	return Point{a.x * b.x}
}

fn (a Point) - (b Point) Point {
	return Point{a.x - b.x}
}

fn main() {
	println(lib.f(other.Point{1}, other.Point{2}).x)
	println(lib.f(Point{3}, Point{4}).x)
}
