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
	mut list := []Shape{}
	if x is Square {
		list << x
	}
	println(list.len)
	println(list[0].area())
}

fn main() {
	run()
}
