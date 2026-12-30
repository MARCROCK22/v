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

const x = Shape(Square{4})

fn run() {
	match x {
		Square { println(x.side) }
		else { println('other') }
	}
}

fn main() {
	run()
}
