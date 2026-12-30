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
		Square { println(x.side) }
		else { println(x.area()) }
	}
}

fn main() {
	run(Shape(Circle{2}))
}
