module util

pub fn wrap[T](x T) []T {
	return [x]
}

pub fn same[T](x T) T {
	return x
}

pub fn text[T](x T) string {
	return wrap(x).str() + same(x).str()
}

pub struct Box[T] {
pub:
	value T
}

pub fn (b Box[T]) text() string {
	return wrap(b.value).str()
}
