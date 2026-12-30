module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub struct S {
pub:
	n int
}

pub fn (a S) unused(b S) (Box[S], Box[i64]) {
	return Box[S]{S{a.n + b.n}}, Box[i64]{0}
}
