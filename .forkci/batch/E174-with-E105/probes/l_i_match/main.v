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

fn run(x Shape) {
	match x {
		Circle { println(x.radius) }
		Square { println(x.side) }
		else { println('other') }
	}
}

fn main() {
	run(Shape(Square{4}))
}
