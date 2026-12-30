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

pub fn (b Box[T]) get() T {
	return b.v
}

pub fn pack(n int) Box[Thing] {
	return Box[Thing]{Thing{n}}
}

pub fn unpack[T](b Box[T]) T {
	c := Box[T]{b.v}
	return c.v
}

pub fn list(n int) []Box[Thing] {
	return [Box[Thing]{Thing{n}}]
}
