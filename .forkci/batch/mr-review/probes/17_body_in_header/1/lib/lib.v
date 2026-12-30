module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub:
	value T
}

fn wrap[T](x T) Box[T] {
	return Box[T]{x}
}

pub fn outer(n int) (Box[int], string) {
	if n > 9 {
		panic('big')
	}
	return wrap[int](n), 'a'
}
