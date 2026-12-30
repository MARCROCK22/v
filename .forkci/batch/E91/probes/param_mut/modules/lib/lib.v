module lib

pub struct Box[T] {
pub mut:
	value T
}

pub fn used() int {
	return 1
}

pub fn unused(mut b Box[int]) int {
	b.value++
	return b.value
}
