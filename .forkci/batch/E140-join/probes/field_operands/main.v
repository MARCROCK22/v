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
	println(lib.Pair[Point]{Point{1}, Point{2}}.gap().x)
}
