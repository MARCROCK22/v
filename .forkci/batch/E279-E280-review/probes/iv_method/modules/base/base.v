module base

pub struct Box[T] {
pub mut:
	value T
}

pub interface Base {
	get() Box[int]
}

