interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

struct Line {}

fn (l Line) area() int {
	return 0
}


const shape = Shape(Square{3})

const x = shape as Square

fn main() {
	println(x.side)
}
