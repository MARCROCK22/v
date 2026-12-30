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

interface Named {
	area() int
	side int
}

fn run(x Shape) {
	if x is Named {
		println(x.side)
	}
}

fn main() {
	run(Shape(Square{4}))
}
