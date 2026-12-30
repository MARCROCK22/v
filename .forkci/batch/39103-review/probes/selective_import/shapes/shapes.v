@[generated]
module shapes

pub struct thing {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn new_thing(n int) thing {
	return thing{n}
}
