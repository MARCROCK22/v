module other

pub struct Box[T] {
pub:
	k int = 9
	a T
}

pub fn f() string {
	b := Box[string]{
		a: 'one'
	}
	return '${b.a} ${b.k} ${Box[int]{}.k}'
}
