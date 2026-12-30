module other

pub struct Box[T] {
pub:
	v T
	n int
}

pub fn f() int {
	b := Box[int]{
		v: 1
		n: 2
	}
	return b.n
}
