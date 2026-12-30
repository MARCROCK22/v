module other

pub struct Crate[T] {
pub:
	v T
	n [3]int
}

pub fn f() int {
	b := Crate[int]{
		v: 1
		n: [1, 2, 4]!
	}
	return b.n[2]
}
