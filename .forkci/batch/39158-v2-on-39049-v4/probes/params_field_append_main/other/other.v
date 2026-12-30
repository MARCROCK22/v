module other

pub struct Box[T] {
pub mut:
	k int = 9
	a T
	l []T = []T{len: 2}
}

pub fn f() string {
	mut b := Box[string]{
		l: ['a']
	}
	b.l << 'b'
	return b.l.join('-')
}
