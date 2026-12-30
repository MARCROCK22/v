struct Circle {
	radius int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

type Shape = Circle | Square

const shape = Shape(Square{4})

fn run() {
	match shape {
		Circle { println(shape.radius) }
		Square { println(shape.area() + shape.side) }
	}
}

fn main() {
	run()
}
