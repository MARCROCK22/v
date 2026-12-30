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
	n := if x is Square { x.side } else { 0 }
	println(n)
}

fn main() {
	run(Shape(Square{4}))
}
