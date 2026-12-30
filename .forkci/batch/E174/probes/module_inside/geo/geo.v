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

fn get() ?int {
	return 5
}

pub const shape = Shape(Square{4})
pub const maybe = get()

pub fn inside() int {
	if shape is Square {
		if maybe != none {
			return shape.side + maybe
		}
	}
	return 0
}
