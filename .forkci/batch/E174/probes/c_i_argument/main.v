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

fn show(s Shape) {
	println(s.area())
}

fn side(s Square) int {
	return s.side
}

const x = Shape(Square{4})

fn run() {
	if x is Square {
		show(x)
		println(side(x))
	}
}

fn main() {
	run()
}
