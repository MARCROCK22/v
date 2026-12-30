module mid

pub struct Box[T] {
pub:
	v T
}

pub struct Item {
pub:
	id int
}

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub fn deep[T](b Box[Box[T]]) T {
	return b.v.v
}
