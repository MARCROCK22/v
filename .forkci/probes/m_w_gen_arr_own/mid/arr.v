module mid

import value { Value }

pub fn touch() {}

pub fn arr() []Value {
	return []Value{len: 2}
}

pub fn arr_of[T]() []T {
	return []T{len: 2}
}
