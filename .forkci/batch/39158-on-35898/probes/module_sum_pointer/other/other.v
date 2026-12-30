module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	b := &Box[int]{
		a: 2
	}
	return (b.k + b.a).str()
}
