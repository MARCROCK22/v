struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

interface Shape {
	area() int
}

const shape = Shape(Square{4})

fn main() {
	if shape is Square {
		println(shape.side)
	}
}
