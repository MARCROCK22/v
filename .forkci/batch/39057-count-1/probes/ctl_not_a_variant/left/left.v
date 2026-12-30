module left

pub struct Item {
pub mut:
	a int = 1
}

pub fn (i Item) text() string {
	return 'left item ${i.a}'
}

pub enum Kind {
	low  = 3
	high = 5
}

pub struct Box[T] {
pub:
	value T
}

pub type Id = int
pub type Number = int | f64

pub interface Shape {
	area() int
}
