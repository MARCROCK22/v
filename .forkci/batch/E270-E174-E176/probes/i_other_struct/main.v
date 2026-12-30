interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

const x = Shape(Square{4})

fn run() {
	if x is Square {
		x := Square{3}
		println(x.area())
	}
}

fn main() {
	run()
}
