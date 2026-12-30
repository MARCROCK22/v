module tags

pub struct Cell[T] {
pub:
	n T
}

pub fn first[T](values []T) T {
	r := Cell[T]{
		n: values[0]
	}
	return r.n
}

pub fn made[T](x T) Cell[T] {
	return Cell[T]{
		n: x
	}
}
