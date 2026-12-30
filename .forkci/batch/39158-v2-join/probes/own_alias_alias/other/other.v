module other

pub struct S[T] {
pub:
	y T
}

pub type Box[T] = S[T]

pub fn f() string {
	b := Box[int](S[int]{
		y: 6
	})
	return '${b.y}'
}
