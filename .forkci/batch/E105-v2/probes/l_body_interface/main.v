interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

fn run(shape Shape) {
	if shape is Square {
		println(shape.side)
	}
}

fn main() {
	run(Shape(Square{4}))
}
