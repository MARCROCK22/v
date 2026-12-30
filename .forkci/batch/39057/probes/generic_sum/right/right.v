module right

pub struct Item {
pub mut:
	name string = 'r'
	b    int    = 2
}

pub fn (i Item) text() string {
	return 'right item ${i.b}'
}

pub enum Kind {
	low  = 7
	high = 9
}

pub struct Box[T] {
pub:
	count int = 4
	value T
}

pub type Id = int
pub type Number = string | bool

pub interface Shape {
	name() string
}
