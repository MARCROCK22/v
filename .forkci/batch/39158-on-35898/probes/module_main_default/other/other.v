module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

struct D {
	b Box[int] = Box[int]{
		a: 6
	}
}

pub fn f() string {
	return D{}.b.a.str()
}
