struct Circle {
	radius int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

fn (c Circle) area() int {
	return 3 * c.radius
}

interface Shape {
	area() int
}

const shape = Shape(Square{4})

fn main() {
	if shape is Square {
		s := shape as Square
		println(s.side)
	}
}
