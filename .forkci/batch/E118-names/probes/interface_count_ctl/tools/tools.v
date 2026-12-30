module tools

pub const zz_act = work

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
	println(zz_act(Square{ side: 3 }))
}
