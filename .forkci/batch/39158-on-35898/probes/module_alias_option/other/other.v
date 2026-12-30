module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

fn o() ?Box[int] {
	return Box[int]{
		a: 8
	}
}

pub fn f() string {
	b := o() or { return 'none' }
	return b.a.str()
}
