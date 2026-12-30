module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

pub fn f() string {
	return '${Box[int]{}.l.len} ${Box[string]{}.l}'
}
