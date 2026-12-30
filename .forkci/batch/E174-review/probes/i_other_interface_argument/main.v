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

fn name_of(n Named) string {
	return n.name()
}

fn run() {
	if x is Named {
		println(name_of(x))
	}
}

fn main() {
	run()
}
