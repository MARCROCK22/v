module other

pub struct Box[T] {
pub:
	v T
	n u8
}

pub fn f() int {
	b := Box[int]{
		v: 1
		n: 2
	}
	return int(b.n)
}
