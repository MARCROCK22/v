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
		if true {
			x := 9
			println(x + 1)
		}
		println(x.side)
	}
}

fn main() {
	run()
}
