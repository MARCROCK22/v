module mid

pub struct Pair[A, B] {
pub:
	a A
	b B
}

pub struct Item {
pub:
	id int
}

pub fn mk[A, B](a A, b B) Pair[A, B] {
	return Pair[A, B]{ a: a, b: b }
}

pub fn second[A, B](p Pair[A, B]) B {
	return p.b
}

pub struct Own[T] {
pub:
	p Pair[T, Item]
}
