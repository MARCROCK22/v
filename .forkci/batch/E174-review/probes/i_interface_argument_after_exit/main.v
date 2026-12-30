interface Shape {
	area() int
}

interface Named {
	name() string
}

struct Square {
mut:
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

fn (s Square) name() string {
	return 'square'
}

struct Circle {
	radius int
}

fn (c Circle) area() int {
	return 3 * c.radius
}

const x = Shape(Square{4})

fn area_of(s Shape) int {
	return s.area()
}

fn run() {
	if x !is Square {
		return
	}
	println(area_of(x))
	println(x.side)
}

fn main() {
	run()
}
