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

fn run() {
	match shape {
		Circle { println(shape.radius) }
		Square { println(shape.side) }
		else { println('other') }
	}
}

fn main() {
	run()
}
