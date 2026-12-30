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

fn never() int {
	return 0
}

const x = Shape(Square{4})

fn run() {
	n := match x {
		Circle { x.radius }
		Square { x.side + never() }
		else { 0 }
	}
	println(n)
}

fn main() {
	run()
}
