module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}

pub fn unused(b ...?Box[int]) int {
	x := b[0] or { return 0 }
	return x.value
}
