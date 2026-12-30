fn yes() bool {
	return true
}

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



fn main() {
	x := if yes() { Shape(Square{3}) } else { Shape(Line{}) }
	println(x.area())
}
