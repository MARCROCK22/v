module unknowns

pub struct Item {
pub:
	n int
}

pub struct Box[T] {
pub:
	v T
}

pub fn wrap[T](v T) Box[T] {
	return Box[T]{
		v: v
	}
}

pub fn first[T](xs []T) ?T {
	if xs.len == 0 {
		return none
	}
	return xs[0]
}
