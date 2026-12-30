module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn (x Box[T]) + (y Box[T]) Box[T] {
	return Box[T]{
		a: x.a + y.a
	}
}

pub fn f() int {
	b := Box[int]{
		a: 1
	} + Box[int]{
		a: 2
	}
	return b.a + b.k
}
