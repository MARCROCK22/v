module other

pub struct Box[T] {
pub:
	k int = 1
	v T
}

pub fn f() int {
	return Box[int]{}.k
}
