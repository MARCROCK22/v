module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

const fixed = Box[int]{
	a: 7
}

pub fn f() string {
	return fixed.a.str()
}
