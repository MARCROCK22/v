import lib

interface MyPoint {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

fn main() {
	println(lib.f(MyPoint(Square{3})))
}
