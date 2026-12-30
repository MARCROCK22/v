module tools

pub const count = work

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

pub fn work(s Shape) int {
	return s.area()
}

pub fn run() {
	println(count(Square{ side: 3 }))
}
