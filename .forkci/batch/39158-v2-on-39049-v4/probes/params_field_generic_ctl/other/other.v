module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

fn last[T](b Box[T]) T {
	return b.l[b.l.len - 1]
}

pub fn f() string {
	return last[string](Box[string]{ l: ['x', 'y'] })
}
