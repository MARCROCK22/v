module other

pub struct Base {
pub:
	k int = 9
}

pub struct Box[T] {
	Base
pub:
	v T
	t string
}

pub fn f() string {
	l := [Box[int]{ Base: Base{ k: 2 }, v: 4, t: 'a' }]
	b := l[0]
	return '${b.k} ${b.v} ${b.t}'
}
