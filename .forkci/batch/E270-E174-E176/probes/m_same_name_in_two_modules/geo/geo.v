module geo

pub interface Shape {
	area() int
}

pub struct Square {
pub:
	side int
}

pub fn (s Square) area() int {
	return s.side * s.side
}

pub const x = Shape(Square{4})

pub fn show() {
	if x is Square {
		println(x.side)
	}
}
