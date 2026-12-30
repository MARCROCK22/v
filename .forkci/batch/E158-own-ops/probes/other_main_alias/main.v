import lib

type Point = int

fn (a Point) + (b Point) Point {
	return Point(int(a) + int(b) + 10)
}

fn (a Point) - (b Point) Point {
	return Point(int(a) - int(b) - 21)
}

fn main() {
	println(int(lib.f(Point(1), Point(2))))
}
