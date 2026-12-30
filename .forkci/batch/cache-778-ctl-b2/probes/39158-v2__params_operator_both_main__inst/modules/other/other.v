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

pub fn (x Box[T]) == (y Box[T]) bool {
	return x.a == y.a
}

pub fn (x Box[T]) < (y Box[T]) bool {
	return x.a < y.a
}

pub fn f() string {
	c := Box[int]{ a: 1 } + Box[int]{ a: 2 }
	return '${c.a} ${Box[int]{ a: 1 } == Box[int]{ a: 1 }}'
}
