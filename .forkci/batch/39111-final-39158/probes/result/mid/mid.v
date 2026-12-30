module mid

import value { Box }

pub fn find[T](v T, ok bool) !Box[T] {
	if ok {
		return Box[T]{ v: v }
	}
	return error('no')
}
