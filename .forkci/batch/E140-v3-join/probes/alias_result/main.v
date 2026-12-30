import lib

type Label = int

struct Point {
	x int
}

fn (p Point) label() Label {
	return Label(p.x + 5)
}

fn main() {
	println(lib.f(Point{1}))
}
