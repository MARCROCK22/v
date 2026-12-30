module other

pub struct Box[T] {
pub:
	a T
}

pub fn f() int {
	return Box[int]{}.a
}

pub struct Item {
pub:
	name string
}
