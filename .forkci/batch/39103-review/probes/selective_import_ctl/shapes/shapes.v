@[generated]
module shapes

pub struct Thing {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn new_thing(n int) Thing {
	return Thing{n}
}
