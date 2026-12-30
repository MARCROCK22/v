module other

pub struct Box[T] {
pub:
	a T
	l []T = []T{len: 2}
}

pub fn f() int {
	return Box[int]{}.l.len + Box[string]{
		a: 'x'
	}.l.len
}
