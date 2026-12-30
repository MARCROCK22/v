module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	b := Box[string]{
		a: 'own'
	}
	return '${b.a} ${b.k}'
}
