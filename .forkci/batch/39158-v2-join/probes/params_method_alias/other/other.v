module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

fn (b Box[T]) last() T {
	return b.l[b.l.len - 1]
}

pub fn f() string {
	return Box[string]{ l: ['x', 'y'] }.last()
}
