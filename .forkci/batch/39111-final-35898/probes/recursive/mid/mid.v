module mid

import value { Node }

pub struct L[T] {
pub mut:
	head ?&Node[T]
}

pub fn (l L[T]) sum() T {
	mut s := T(0)
	mut n := l.head
	for {
		x := n or { break }
		s += x.v
		n = x.next
	}
	return s
}
