module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

struct H {
	b Box[string]
}

pub fn f() string {
	return '${H{}.b.l}'
}
