module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused(b ...Box[int]) int {
	mut n := 0
	for x in b {
		n += x.value
	}
	return n
}
