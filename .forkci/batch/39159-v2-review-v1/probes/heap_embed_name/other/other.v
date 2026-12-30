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
	b := &Box[int]{ Base: Base{ k: 2 }, v: 4, t: 'a' }
	return '${b.k} ${b.v} ${b.t}'
}
