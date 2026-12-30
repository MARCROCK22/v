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

pub fn sum[T](p Pair[T, Item]) T {
	return p.a + T(p.b.id)
}
