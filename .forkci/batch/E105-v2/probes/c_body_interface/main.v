interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

const shape = Shape(Square{4})

fn run() {
	if shape is Square {
		println(shape.side)
	}
}

fn main() {
	run()
}
