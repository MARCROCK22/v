module lib

pub struct Point {
pub:
	name string
}

pub struct Sum[T] {
pub mut:
	total T
}

pub fn (mut s Sum[T]) add(b T) {
	s.total = s.total + b
	s.total += b
}
