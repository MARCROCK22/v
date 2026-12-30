import lib

interface Point {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

fn main() {
	println(lib.f(Point(Square{3})))
}
