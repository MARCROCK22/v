module tree

import left
import right

pub type Any = left.Item | right.Item | int

pub fn text(a Any) string {
	return match a {
		left.Item { 'left ${a.a}' }
		right.Item { 'right ${a.b}' }
		int { 'int ${a}' }
	}
}

pub fn wrap[T](v T) Any {
	return Any(v)
}

pub fn has[T](a Any) bool {
	return a is T
}
