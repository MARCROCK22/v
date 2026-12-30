module inner

pub struct Box[T] {
pub:
	a T
	l []T = []T{len: 2}
}

pub fn f() string {
	b := Box[string]{
		l: ['x', 'y']
	}
	return '${Box[int]{}.l.len} ${b.l.join('')}'
}
