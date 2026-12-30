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

pub fn (b Box[T]) get() T {
	return b.v
}

pub fn pack(n int) Box[thing] {
	return Box[thing]{thing{n}}
}

pub fn unpack[T](b Box[T]) T {
	c := Box[T]{b.v}
	return c.v
}

pub fn list(n int) []Box[thing] {
	return [Box[thing]{thing{n}}]
}
