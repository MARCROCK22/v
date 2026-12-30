module store

pub struct Stack[T] {
pub mut:
	items []T
}

pub fn (mut s Stack[T]) push(x T) {
	s.items << x
}

pub fn fill[T](mut items []T, x T) {
	items << x
	items[0] = x
}
