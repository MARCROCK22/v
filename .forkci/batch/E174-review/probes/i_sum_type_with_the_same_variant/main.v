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

type Figure = Circle | Square

const figure = Figure(Square{3})

fn run() {
	if x is Square {
		println(x.side)
	}
	if figure is Square {
		println(figure.side)
	}
}

fn main() {
	run()
}
