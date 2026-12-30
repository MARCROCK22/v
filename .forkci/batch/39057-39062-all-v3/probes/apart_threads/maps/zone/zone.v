module zone

pub const limit = 3

pub enum Level {
	low  = 3
	high = 5
}

pub type Number = int

pub type Either = Shared | int

pub interface Named {
	text() string
}

pub struct Shared {
pub mut:
	label string
	id    int
}

pub fn (s Shared) text() string {
	return 'zone ${s.label} ${s.id}'
}

pub fn (mut s Shared) rename(label string) {
	s.label = label
}

pub struct Box[T] {
pub mut:
	value T
}

pub fn (b Box[T]) get() T {
	return b.value
}
