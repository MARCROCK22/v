interface Shape {
	area() int
}

struct Square {
	side int
}

fn (s Square) area() int {
	return s.side * s.side
}

fn on_interface(mut s Shape) {
	old, step := s, 1
	s = Square{step}
	println(old.area())
	println(s.area())
}

fn main() {
	mut s := Shape(Square{3})
	on_interface(mut s)
}
