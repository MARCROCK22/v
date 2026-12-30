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

fn run(shape Shape) {
	match shape {
		Circle { println(shape.radius) }
		Square { println(shape.area() + shape.side) }
	}
}

fn main() {
	run(Square{4})
}
