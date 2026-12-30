interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

const value = Shape(Square{4})

fn main() {
	if value is Square {
		println(value.side)
		if true {
			value := 9
			println(value + 1)
		}
		println(value.side)
	}
}
