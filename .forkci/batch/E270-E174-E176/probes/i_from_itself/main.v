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
		x := x.side
		println(x + 1)
	}
}

fn main() {
	run()
}
