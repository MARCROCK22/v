module mid

import value

pub struct G[T] {
pub:
	b value.Box[T]
}

pub struct Plain {
pub:
	b value.Item
}

pub fn box(v int) value.Box[int] {
	return value.Box[int]{
		v: v
	}
}

pub fn item(v int) value.Item {
	return value.Item{
		v: v
	}
}

pub fn take(i value.Item) int {
	return i.n
}
