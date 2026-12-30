module tags

pub struct Reader[T] {
pub:
	n T
}

pub fn first[T](values []T) T {
	r := Reader[T]{
		n: values[0]
	}
	return r.n
}

pub fn made[T](x T) Reader[T] {
	return Reader[T]{
		n: x
	}
}
