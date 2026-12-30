module other

pub struct Crate[T] {
pub:
	v T
	n u8
}

pub fn f() int {
	b := Crate[int]{
		v: 1
		n: 2
	}
	return int(b.n)
}
