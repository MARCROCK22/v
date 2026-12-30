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

pub fn (b Box[T]) get() T {
	return b.v
}

pub fn make(n int) Box[thing] {
	return Box[thing]{thing{n}}
}

pub fn list(n int) []Box[thing] {
	return [Box[thing]{thing{n}}]
}
