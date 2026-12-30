module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

pub fn f() string {
	b := []Box[string]{len: 2}
	return '${b[1].l}'
}
