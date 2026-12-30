module lib

pub struct Holder[T] {
pub mut:
	v T
}

pub fn zero[T]() T {
	return T{}
}

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() int {
	return Box[int]{}.k
}
