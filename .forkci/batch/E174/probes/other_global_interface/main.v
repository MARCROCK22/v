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

__global shape = Shape(Square{4})

fn main() {
	if shape is Square {
		println(shape.side)
	}
}
