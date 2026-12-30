module mid

import value { Error }

pub type Any = bool | int | string

pub fn run(a Any) string {
	match a {
		int, string {
			e := Error{}
			return value.ename(e)
		}
		else { return 'else' }
	}
}

pub fn arr(a Any) string {
	return match a {
		int, string { value.ename([]Error{len: 1, init: Error{}}[0]) }
		else { 'else' }
	}
}
