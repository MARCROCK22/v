module middle

import deep

pub fn run[T](value T) T {
	return deep.next(value)
}
