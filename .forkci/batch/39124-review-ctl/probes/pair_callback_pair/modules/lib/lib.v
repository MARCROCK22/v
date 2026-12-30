module lib

pub fn used() int {
	return 1
}

pub struct Box[T] {
pub mut:
	value T
}
pub fn unused(f fn () (Box[int], int)) int {
	a, b := f()
	return a.value + b
}
