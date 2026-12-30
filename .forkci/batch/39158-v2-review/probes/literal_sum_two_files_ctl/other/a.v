module other

pub struct Crate[T] {
pub:
	v T
	n int
}

pub fn f() int {
	b := Crate[int]{
		v: 1
		n: 2
	}
	return b.n
}
